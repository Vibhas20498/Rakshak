from django.shortcuts import render

def home(request):
    """View function for the home/landing page of the site."""
    return render(request, 'core/index.html') 