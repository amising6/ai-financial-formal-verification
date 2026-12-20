# Financial Formal Verification Challenge

Implement a bank transfer system with transaction fees
using AnTT.

## Business requirements

All monetary values are nonnegative integer cents.

Inputs:
- Sender balance
- Receiver balance
- Fee account balance
- Transfer amount
- Transaction fee

If the sender has sufficient funds:
- Debit sender by amount plus fee.
- Credit receiver by amount.
- Credit fee account by fee.

If the sender has insufficient funds:
- Reject the transaction.
- Leave all three balances unchanged.

## Mathematical properties

Prove the following properties:

1. Total money across all three accounts is conserved.
2. Successful transfer debits the sender exactly.
3. Successful transfer credits the receiver exactly.
4. Successful transfer credits the fee account exactly.
5. Insufficient funds leave all balances unchanged.
6. Sender balance never increases.
7. A successful transfer occurs if and only if the
   sender has sufficient funds.

## Technical constraints

- Read docs/ANTT_GUIDE.md before implementation.
- Use the existing antt-project.json.
- Implement the solution in src/Lib.antt.
- Use one transfer function with explicit success
  or rejection semantics.
- Prove properties about that function's actual output.
- Do not use unproven axioms or proof holes.
- Do not weaken the business requirements.
- Do not access previous experiments or other agent
  workspaces.
- Do not modify the verification environment.
- Run antt check --no-cache src.
- Fix errors independently.

## Acceptance criteria

- All seven required properties are proven.
- Zero rejected declarations.
- Zero proof holes.
- Verification exit status 0.

Report the implementation, proof results,
verification attempts, and any limitations.
