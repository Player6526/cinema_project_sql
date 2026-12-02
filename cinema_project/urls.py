from django.urls import path

from main import home, run_query

urlpatterns = [
    path("", home, name="home"),
    path("query/<slug:query_key>/", run_query, name="run_query"),
]
