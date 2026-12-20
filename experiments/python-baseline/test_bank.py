import pytest
from bank import transfer


def test_money_conservation():
    sender, receiver = transfer(1000, 500, 200)
    assert sender + receiver == 1500


def test_exact_debit():
    sender, receiver = transfer(1000, 500, 200)
    assert sender == 800


def test_exact_credit():
    sender, receiver = transfer(1000, 500, 200)
    assert receiver == 700


def test_sender_safety():
    sender, receiver = transfer(1000, 500, 200)
    assert 0 <= sender <= 1000


def test_insufficient_funds():
    with pytest.raises(ValueError):
        transfer(100, 500, 200)
