from z3 import Int, Solver, Not, And
from bank import debit, credit
import time
import sys
failed = False

sender = Int("sender")
receiver = Int("receiver")
amount = Int("amount")

new_sender = debit(sender, amount)
new_receiver = credit(receiver, amount)

preconditions = [
    sender >= 0,
    receiver >= 0,
    amount >= 0,
    amount <= sender
]

invariants = {
    "Money conservation":
        new_sender + new_receiver == sender + receiver,

    "Exact debit":
        new_sender + amount == sender,

    "Exact credit":
        new_receiver == receiver + amount,

    "Sender safety":
        And(new_sender >= 0, new_sender <= sender)
}

for name, invariant in invariants.items():
    solver = Solver()
    solver.add(*preconditions)
    solver.add(Not(invariant))

    start = time.perf_counter()
    result = solver.check()
    elapsed = time.perf_counter() - start

    print(f"{name}: {result} ({elapsed:.6f}s)")

    if str(result) != "unsat":
        failed = True

    if str(result) == "sat":
        print("Counterexample:", solver.model())
sys.exit(1 if failed else 0)
