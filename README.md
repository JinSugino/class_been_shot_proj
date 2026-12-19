# BeEn Shot（授業用）

BeEngineer「Flutter SNS」教科書の「投稿画面の作成」まで進めた状態のプロジェクトです。

| フォルダ | 中身 |
|---|---|
| `been_shot/` | バックエンド（Django + Django REST framework） |
| `been_shot_fe/` | フロントエンド（Flutter） |
| `scripts/check_api.py` | API の動作をまとめて確認するスクリプト |

動作確認した環境: Python 3.11 / Django 5.2 / Flutter 3.47（Dart 3.13）

---

## 0. フォルダ名について

- クローンしたときの一番外側のフォルダ名（`been_shot_proj`、`been_shot_init` など）は自由に付けて構いません。コードの中でこの名前を使っている場所はありません。
- `been_shot/` と `been_shot_fe/` の名前を変えても動きます。ただし、手順の説明と揃えるため、そのままにしておくのがおすすめです。
- 変えてはいけないもの:
  - Django の `config/`、`accounts/`、`posts/`（設定ファイルの中で名前を使っています）
  - Flutter の `pubspec.yaml` の `name: been_shot_fe`（`test/` の中の `package:been_shot_fe/...` で使っています）
- 自分で `flutter create` したプロジェクト（名前が違う）に `lib/` をコピーする場合、`lib/` の中は相対パスで import しているので、そのまま動きます。`test/` をコピーするときは、`package:been_shot_fe/` を自分のプロジェクト名に書き換えてください。
- フォルダのパスに日本語や空白が入っていると、`flutter analyze` やビルドが失敗することがあります。英数字だけの場所（例: `~/dev/been_shot_proj`）に置いてください。

---

## 1. クローン

```bash
git clone https://github.com/JinSugino/class_been_shot_proj.git been_shot_proj
cd been_shot_proj
```

最後の `been_shot_proj` が、作られるフォルダの名前です。好きな名前にできます。

---

## 2. バックエンド（Django）

### 2-1. 仮想環境を作ってパッケージを入れる

macOS:

```bash
cd been_shot
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

Windows（PowerShell）:

```powershell
cd been_shot
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

> PowerShell で「スクリプトの実行が無効」と出たら、先に `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` を実行してください。

以降のコマンドは、行頭に `(.venv)` が表示されている状態で、`been_shot/` の中で実行します。

### 2-2. データベースを作る

```bash
python manage.py migrate
python manage.py loaddata sample_data.json
```

`db.sqlite3` はリポジトリに含めていません。`migrate` で新しく作られます。
`sample_data.json` を読み込むと、ユーザー 5 人と投稿 20 件が入ります。投稿の画像（`media/post_photos/sample_1.png`〜`sample_5.png`）はリポジトリに含まれています。

### 2-3. 管理者（スーパーユーザー）を用意する

サンプルデータの `admin`（`admin@admin.com`）はすでに管理者ですが、パスワードは分かりません。次のどちらかで用意してください。

**A. サンプルの admin にパスワードを設定する（おすすめ）**

```bash
python manage.py changepassword admin@admin.com
```

**B. 自分用の管理者を新しく作る**

```bash
python manage.py createsuperuser
```

`Email address` と `Username` は、サンプルデータと重ならないもの（例: `me@example.com` / `me`）にしてください。

> `createsuperuser` を `loaddata` より先に実行すると、サンプルデータの admin（id=1）に上書きされて、そのアカウントでログインできなくなります。必ず `loaddata` の後に実行してください。

### 2-4. サーバーを起動する

```bash
python manage.py runserver
```

ブラウザで http://127.0.0.1:8000/admin を開き、2-3 のアカウントでログインできれば OK です。
サーバーはこのターミナルで動かしたままにして、以降は別のターミナルで作業します。

### 2-5. アプリ用のテストユーザーを作る

アプリのログイン画面は「メールアドレス + パスワード」でログインします。新規登録 API でユーザーを作ってください（アプリの新規登録画面から作っても同じです）。

macOS:

```bash
curl -X POST http://127.0.0.1:8000/api/auth/users/ \
  -H "Content-Type: application/json" \
  -d '{"username":"tester","email":"tester@example.com","password":"beenshot2026"}'
```

Windows（PowerShell）では `curl` ではなく `curl.exe` と書き、JSON の `"` を `\"` にします:

```powershell
curl.exe -X POST http://127.0.0.1:8000/api/auth/users/ -H "Content-Type: application/json" -d '{\"username\":\"tester\",\"email\":\"tester@example.com\",\"password\":\"beenshot2026\"}'
```

`{"username":"tester","email":"tester@example.com"}` が返ってくれば作成できています。

---

## 3. API をまとめて確認する

runserver を起動したまま、**リポジトリの一番外側のフォルダ**で実行します。

```bash
python3 scripts/check_api.py
```

Windows は `python scripts\check_api.py` です。Python の標準機能だけで動くので、`.venv` を有効にしていなくても実行できます。

確認する内容:

| 区分 | 内容 |
|---|---|
| 認証 | 新規登録 / ログイン / パスワード違いで 401 / トークン検証 / トークン再発行 |
| 投稿一覧 | トークンなしで 401 / トークンありで 200 |
| 投稿 | 画像付きで作成（201） / 投稿者が自分になる / 詳細 / 画像の取得 / 他人は更新・削除できない（403） / 自分は更新・削除できる |
| その他 | サンプル画像 / 管理画面 |

最後に `結果: ○ 件 OK / 0 件 NG` と出れば全部 OK です。NG があると、期待した結果と実際の応答が表示されます。

- 確認用のユーザー `apicheck1` と `apicheck2` が作られます（2 回目以降はそのまま使います）。
- 作った投稿は最後に削除されます。

### 個別に curl で確かめる場合（macOS）

```bash
# ログインしてトークンを取得（access と refresh が返る）
curl -X POST http://127.0.0.1:8000/api/auth/token/ \
  -H "Content-Type: application/json" \
  -d '{"email":"tester@example.com","password":"beenshot2026"}'

# 返ってきた access と refresh を変数に入れる
ACCESS=ここにaccessを貼る
REFRESH=ここにrefreshを貼る

# トークン検証
curl -X POST http://127.0.0.1:8000/api/auth/token/verify/ \
  -H "Content-Type: application/json" -d "{\"token\":\"$ACCESS\"}"

# トークン再発行
curl -X POST http://127.0.0.1:8000/api/auth/token/refresh/ \
  -H "Content-Type: application/json" -d "{\"refresh\":\"$REFRESH\"}"

# 投稿一覧
curl http://127.0.0.1:8000/api/posts/ -H "Authorization: Bearer $ACCESS"

# 画像付きで投稿（画像のパスは手元のファイルに変える）
curl -X POST http://127.0.0.1:8000/api/posts/ -H "Authorization: Bearer $ACCESS" \
  -F "content=curl から投稿" -F "photo=@media/post_photos/sample_1.png"

# 投稿の詳細（1 の部分は投稿の id）
curl http://127.0.0.1:8000/api/posts/1/ -H "Authorization: Bearer $ACCESS"
```

---

## 4. フロントエンド（Flutter）

新しいターミナルで:

```bash
cd been_shot_fe
flutter pub get
```

`*.g.dart` と `*.freezed.dart`（自動生成ファイル）はリポジトリに含まれているので、`build_runner` を実行しなくても動きます。
`models/` や `providers/` を書き換えたときだけ、次のコマンドで作り直してください。

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 起動する

起動できる端末を確認します:

```bash
flutter devices
```

| 端末 | コマンド |
|---|---|
| iPhone シミュレータ（macOS） | `flutter run`（iPhone を選ぶ） |
| Android エミュレータ | `flutter run --dart-define=DOMAIN=10.0.2.2:8000` |
| Chrome | `flutter run -d chrome`（`localhost:8000` に接続します） |

- Android エミュレータの中から見ると、`localhost` はエミュレータ自身を指します。パソコンの Django にアクセスするには `10.0.2.2` を使います。
- Chrome では「画像を追加」（`image_picker` + `MultipartFile.fromFile`）が動きません。投稿画面の確認には iPhone シミュレータか Android エミュレータを使ってください。

### 動作確認の流れ

1. 起動するとログイン画面が表示される
2. 2-5 で作ったユーザーでログインすると「ログインしました」と出て、ホームに投稿一覧が表示される
3. 右下の ＋ を押すと「ポストの作成」画面が開く
4. 文章を入れ、「画像を追加」で写真を選び、「投稿」を押す
5. 「投稿が完了しました」と出て、ホームの一番上に自分の投稿が表示される

> iPhone シミュレータに写真を入れるには、画像ファイルをシミュレータの画面にドラッグ＆ドロップします。

---

## 5. うまくいかないとき

| 症状 | 確認すること |
|---|---|
| `pip install` で失敗する | `.venv` が有効か（行頭に `(.venv)` があるか）。Python 3.10 以上か |
| `loaddata` で `no such table` | 先に `migrate` を実行したか |
| ログインしても何も起きない（Chrome） | `settings.py` に `corsheaders` が入っているか。`pip install -r requirements.txt` をやり直す |
| アプリで接続エラー（Android） | `--dart-define=DOMAIN=10.0.2.2:8000` を付けて起動したか。runserver が動いているか |
| ホームの画像が表示されない | `media/post_photos/` に sample 画像があるか。`settings.py` の `MEDIA_URL` と `config/urls.py` の `static(...)` |
| `flutter pub get` でバージョンの衝突 | `pubspec.yaml` に同じパッケージが 2 回書かれていないか |
| `flutter analyze` やビルドが途中で落ちる | フォルダのパスに日本語や空白が入っていないか |
| `check_api.py` が「接続できません」 | runserver が起動しているか。ポートが 8000 以外なら `python3 scripts/check_api.py http://127.0.0.1:ポート番号` |
