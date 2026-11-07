# 【DRFビュー関連機能のインポート】
# rest_framework から generics（汎用ビューのベースクラス群）と mixins（特定のCRUD処理を提供する機能拡張クラス群）を読み込む
from rest_framework import generics, mixins

# 【自作シリアライザーのインポート】
# カレントディレクトリ内の serializers.py から先ほど定義した RegisterSerializer クラスを読み込む
from .serializers import RegisterSerializer


# 【APIビューのクラス定義】
# generics.GenericAPIView: 基本的なAPIビュー機能（シリアライザー連携やクエリセット処理）を提供する親クラス
# mixins.CreateModelMixin: POSTリクエストでリソースを新規作成（Create）する self.create() メソッドを提供するクラス
class RegisterView(generics.GenericAPIView, mixins.CreateModelMixin):
    # serializer_class: GenericAPIView が持つ特別なプロパティ（クラス変数）
    # このビューでデータの検証や変換に使用するシリアライザークラス（RegisterSerializer）を指定する
    serializer_class = RegisterSerializer

    # 【HTTP POSTリクエスト用ハンドラメソッド】
    # post: クライアントから HTTP POST リクエストが届いた際に自動的に実行されるメソッド
    # self: RegisterView インスタンス自身
    # request: DRFが作成したリクエストオブジェクト（送信されたJSONデータなどが request.data に入っている）
    # *args: パスパラメータなどの名前なし引数をタプル形式で受け取る（例: /api/users/1/ の "1" など）
    # **kwargs: パスパラメータなどの名前付き引数を辞書形式で受け取る（例: /api/users/<int:pk>/ の pk=1 など）
    def post(self, request, *args, **kwargs):
        # self.create(): Mixin（CreateModelMixin）が提供するメソッド
        # 内部で以下の一連の処理を自動で行う：
        #   1. serializer_class で指定した RegisterSerializer に request.data を渡す
        #   2. シリアライザーの is_valid() を呼び出してバリデーションを実行する
        #   3. バリデーション成功時、シリアライザーの create() を呼んで DB に保存する
        #   4. 成功レスポンス（201 Created と作成データ）またはエラーレスポンス（400 Bad Request）を返す
        # *args, **kwargs をそのまま渡すことで、URLルーティング時のパラメータを create() メソッドへ引き継ぐ
        return self.create(request, *args, **kwargs)