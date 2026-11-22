# Pytest files for the validator logic
from app.services.validator import check_weak_words, validate_id, validate_criteria

def test_weak_words():
    assert 'быстро' in check_weak_words('Система работает быстро')

def test_validate_id():
    assert validate_id('REQ-001') is True
    assert validate_id('123') is False

def test_validate_criteria():
    assert validate_criteria('Достаточно длинный текст критериев') is True
    assert validate_criteria('') is False

