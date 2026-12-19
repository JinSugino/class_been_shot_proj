"""BeEn Shot API 一括チェック

使い方（Django の runserver を起動したまま、別のターミナルで）:
    python scripts/check_api.py
    python scripts/check_api.py http://127.0.0.1:8000   # URL を変える場合

Python 標準ライブラリだけで動くので、.venv を有効にしていなくても実行できる。
確認用ユーザー apicheck1 / apicheck2 を作り（2 回目以降はそのまま使う）、
作った投稿は最後に削除する。
"""

import base64
import json
import sys
import urllib.error
import urllib.request
import uuid

BASE = (sys.argv[1] if len(sys.argv) > 1 else "http://127.0.0.1:8000").rstrip("/")
PASSWORD = "apicheck-Pass-2026"

PNG_1PX = base64.b64decode(
    "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGNgYGAAAAAEAAH2FzhVAAAAAElFTkSuQmCC"
)

results = []


def request(method, path, token=None, data=None, files=None):
    url = path if path.startswith("http") else BASE + path
    headers = {}
    body = None
    if files is not None:
        boundary = uuid.uuid4().hex
        parts = []
        for k, v in (data or {}).items():
            parts.append(
                f'--{boundary}\r\nContent-Disposition: form-data; name="{k}"\r\n\r\n{v}\r\n'.encode()
            )
        for k, (fname, content, ctype) in files.items():
            parts.append(
                f'--{boundary}\r\nContent-Disposition: form-data; name="{k}"; filename="{fname}"\r\n'
                f"Content-Type: {ctype}\r\n\r\n".encode()
                + content
                + b"\r\n"
            )
        parts.append(f"--{boundary}--\r\n".encode())
        body = b"".join(parts)
        headers["Content-Type"] = f"multipart/form-data; boundary={boundary}"
    elif data is not None:
        body = json.dumps(data).encode()
        headers["Content-Type"] = "application/json"
    if token:
        headers["Authorization"] = f"Bearer {token}"
    req = urllib.request.Request(url, data=body, headers=headers, method=method)
    try:
        with urllib.request.urlopen(req, timeout=10) as res:
            status, raw = res.status, res.read()
    except urllib.error.HTTPError as e:
        status, raw = e.code, e.read()
    try:
        payload = json.loads(raw) if raw else None
    except ValueError:
        payload = None
    return status, payload


def check(name, method, path, expect, **kwargs):
    try:
        status, payload = request(method, path, **kwargs)
    except urllib.error.URLError as e:
        print(f"NG  {name}: 接続できません（{e.reason}）。runserver は起動していますか？")
        sys.exit(1)
    ok = status in (expect if isinstance(expect, tuple) else (expect,))
    results.append(ok)
    print(f"{'OK' if ok else 'NG'}  {status}  {method:6} {path}  {name}")
    if not ok:
        print(f"      期待: {expect}  応答: {str(payload)[:200]}")
    return status, payload


def login(username):
    email = f"{username}@example.com"
    check(
        f"新規登録 {username}（作成済みなら 400）",
        "POST",
        "/api/auth/users/",
        (201, 400),
        data={"username": username, "email": email, "password": PASSWORD},
    )
    _, tokens = check(
        f"ログイン {username}",
        "POST",
        "/api/auth/token/",
        200,
        data={"email": email, "password": PASSWORD},
    )
    return tokens or {}


print(f"対象: {BASE}\n")

print("[認証]")
t1 = login("apicheck1")
t2 = login("apicheck2")
access, refresh = t1.get("access"), t1.get("refresh")
if not access:
    print("\nログインできないため中断します。")
    sys.exit(1)
check("ログイン（パスワード違い）", "POST", "/api/auth/token/", 401,
      data={"email": "apicheck1@example.com", "password": "wrong"})
check("トークン検証", "POST", "/api/auth/token/verify/", 200, data={"token": access})
check("トークン検証（不正なトークン）", "POST", "/api/auth/token/verify/", 401, data={"token": "x"})
_, ref = check("トークン再発行", "POST", "/api/auth/token/refresh/", 200, data={"refresh": refresh})
if ref and ref.get("access"):
    access = ref["access"]

print("\n[投稿一覧]")
check("一覧（トークンなし）", "GET", "/api/posts/", 401)
_, posts = check("一覧", "GET", "/api/posts/", 200, token=access)
print(f"      件数: {len(posts) if isinstance(posts, list) else '?'}")

print("\n[投稿の作成・詳細]")
_, created = check(
    "画像付き投稿",
    "POST",
    "/api/posts/",
    201,
    token=access,
    data={"content": "api check"},
    files={"photo": ("check.png", PNG_1PX, "image/png")},
)
pid = (created or {}).get("id")
if created:
    user = (created.get("user") or {}).get("username")
    ok = user == "apicheck1"
    results.append(ok)
    print(f"{'OK' if ok else 'NG'}  投稿者が apicheck1 になっている（実際: {user}）")
if pid:
    path = f"/api/posts/{pid}/"
    check("詳細（トークンなし）", "GET", path, 401)
    _, detail = check("詳細", "GET", path, 200, token=access)
    photo = (detail or {}).get("photo")
    if photo:
        check("投稿画像の取得（media）", "GET", photo, 200)
    check("他人による更新", "PATCH", path, 403, token=t2.get("access"), data={"content": "x"})
    check("他人による削除", "DELETE", path, 403, token=t2.get("access"))
    check("自分で更新", "PATCH", path, 200, token=access, data={"content": "api check edited"})
    check("自分で削除", "DELETE", path, 204, token=access)
    check("削除後の詳細", "GET", path, 404, token=access)

print("\n[その他]")
check("サンプル画像（sample_1.png）", "GET", "/media/post_photos/sample_1.png", 200)
check("管理画面（ログイン画面へ転送）", "GET", "/admin/login/", 200)

ng = results.count(False)
print(f"\n結果: {len(results) - ng} 件 OK / {ng} 件 NG")
sys.exit(1 if ng else 0)
