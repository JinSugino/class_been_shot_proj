# 開発用テストアカウント

ローカル開発用 `db.sqlite3` のみに存在するアカウント。

## アカウント

| 項目 | 値 |
|---|---|
| username | tester |
| email | tester@example.com |
| password | beenshot2026 |

ログイン画面ではメールアドレスとパスワードを入力する。

## 変更履歴

### 2026-10-03 ユーザー作成

- 新規登録API `POST http://127.0.0.1:8000/api/auth/users/` で作成
  - リクエスト: `{"username":"tester","email":"tester@example.com","password":"beenshot2026"}`
  - レスポンス: `201 Created` / `{"username":"tester","email":"tester@example.com"}`
- ログインAPI `POST http://127.0.0.1:8000/api/auth/token/` で動作確認
  - リクエスト: `{"email":"tester@example.com","password":"beenshot2026"}`
  - レスポンス: `200 OK`（access / refresh トークン発行）
- パスワードは Django のバリデーション（8文字以上・一般的でない・数字のみでない・ユーザー情報と類似しない）を満たすよう選定
- 注意: macOS アプリから接続するには `been_shot_fe/macos/Runner/*.entitlements` に `com.apple.security.network.client` の追加が必要（未対応）

### 2026-11-07 ユーザー再作成

- `sample_data.json` で DB を作り直した際に tester が消えていたため、同じ新規登録APIで再作成
- `posts/serializers.py` の `field` → `fields` typo を修正（`GET /api/posts/` が 500 になっていた）
- iOS シミュレータ（iPhone 16 Pro）のログイン画面から tester でログインし「ログインしました」表示を確認
- `db.sqlite3` は git 管理外。新しい環境では `migrate` → `loaddata sample_data.json` → 上記APIで tester 作成
