# The core logic (weak words, ID, criteria)
import re

WEAK_WORDS = ['быстро', 'удобно', 'простой', 'сложный', 'большой', 'маленький']
ID_PATTERN = re.compile(r'^REQ-\d{3}$')

def check_weak_words(text):
    return [w for w in WEAK_WORDS if w in text.lower()]

def validate_id(req_id):
    return bool(ID_PATTERN.match(req_id))

def validate_criteria(criteria):
    return criteria and len(criteria.strip()) >= 10

