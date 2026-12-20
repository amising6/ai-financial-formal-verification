def debit(balance, amount):
    return balance - amount


def credit(balance, amount):
    return balance + amount


def transfer(sender, receiver, amount):
    if min(sender, receiver, amount) < 0:
        raise ValueError("Negative input")

    if amount > sender:
        raise ValueError("Insufficient funds")

    return debit(sender, amount), credit(receiver, amount)
