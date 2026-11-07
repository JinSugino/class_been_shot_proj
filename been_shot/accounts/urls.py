from django.urls import path

from . import views

from rest_framework_simplejwt.views import (
    TokenObtainPairView,
    TokenRefreshView,
    TokenVerifyView,
)

urlpatterns = [
    path("users/", views.RegisterView.as_view(), name="users"),
    path("token/", TokenObtainPairView.as_view(), name="token_obtain_pair"),  # ログイン
    path("token/refresh/", TokenRefreshView.as_view(), name="token_refresh"),  # refresh
    path("token/verify/", TokenVerifyView.as_view(), name="token_verify"),
]