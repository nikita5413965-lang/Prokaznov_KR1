from django.shortcuts import render
from django.conf import settings


def index(request):
  context = {
      'key': settings.FIREBASE_API_KEY
  }
  return render(request, "index.html", context)
