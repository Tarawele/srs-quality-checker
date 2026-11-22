# Flask routes (endpoints)
from flask import Blueprint

main_bp = Blueprint('main', __name__)

@main_bp.route('/')
def index():
    return 'SRS Quality Checker is running!'

