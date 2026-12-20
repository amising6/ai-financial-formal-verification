# AI Financial Formal Verification

### Can AI-generated financial logic be mathematically verified?

An experimental study of formal verification, symbolic reasoning,
property-based testing, and AI-assisted software engineering.

**Author:** Amit Kumar Singh  
**Initiative:** Data Engineering Copilot  
**Website:** https://dataengineeringcopilot.com/  
**Research date:** December 2026

## Overview

AI coding agents can generate software rapidly, but successful
compilation and passing unit tests do not necessarily establish
business correctness.

This project investigates whether mathematical specifications
and independent proof checking can provide stronger guarantees
for AI-generated financial logic.

The experiments use generic financial scenarios and synthetic
inputs. No proprietary enterprise data or business logic is used.

## Technologies

- AnTT: Experimental mathematical proof assistant
- OpenAI Codex: AI coding agent
- Z3: SMT-based symbolic verification
- Pytest: Example-based testing
- Hypothesis: Property-based testing
- Python: Reference implementation
- Ubuntu WSL2: Execution environment

## Experiment 1: Profit calculation

A mathematical profit function was defined and verified:

    profit = selling_price - cost

The proof establishes that profit plus cost equals selling
price whenever selling price is at least cost.

Replacing subtraction with addition caused verification
to fail and produced a counterexample.

## Experiment 2: Bank transfer verification

Four financial invariants were defined:

1. Conservation of money
2. Exact sender debit
3. Exact receiver credit
4. Sender balance never increases

The correct AnTT implementation passed all four proofs.

Three arithmetic implementation mutations and one
precondition experiment were evaluated.

## Experiment 3: Comparative verification

| Scenario | Pytest | Hypothesis | Z3 | AnTT |
|---|---|---|---|---|
| Correct implementation | Pass | Pass | Pass | Pass |
| Double credit | Detected | Detected | Detected | Detected |
| Missing credit | Detected | Detected | Detected | Detected |
| Incorrect debit | Detected | Detected | Detected | Detected |
| Missing precondition | Detected | Missed | Detected | Detected |

Hypothesis missed the final scenario because its input
generator was restricted to valid transfers.

This is a limitation of the selected test specification,
not an inherent limitation of property-based testing.

The precondition scenario differs from the arithmetic
mutations because it changes verification assumptions
for Z3 and AnTT.

### Baseline wall-clock execution time

| Tool | Time |
|---|---:|
| Z3 | 77 ms |
| AnTT | 117 ms |
| Hypothesis | 893 ms |
| Pytest | 999 ms |

These are single-run observations, not statistically
controlled performance benchmarks.

## Experiment 4: AI-generated formal verification

OpenAI Codex was given financial requirements and AnTT
documentation without being supplied the previous solution.

The challenge involved a bank transfer with transaction
fees, sufficient-funds validation, and rejection semantics.

### AI agent configuration

- Model: GPT-6.3-Astra
- Reasoning effort: Low
- Codex CLI: 0.179.0

### Results

| Metric | Result |
|---|---|
| Required mathematical properties | 7 |
| Properties proven | 7 |
| Admitted declarations | 9 |
| Rejected declarations | 0 |
| Proof holes | 0 |
| Verification attempts | 1, agent-reported |
| Independent verification | Passed |
| Independent proof-check time | 0.31 seconds |

### AI-generated proof mutation testing

| Financial defect | Result |
|---|---|
| Double receiver credit | Detected |
| Missing fee collection | Detected |
| Missing fee debit | Detected |
| Incorrect funds validation | Detected |
| Rejected transaction changes balance | Detected |

All five selected implementation mutations were rejected
by the proof checker while the original theorem statements
remained unchanged.

## Verification architecture

```mermaid
flowchart TD
    A[Human-defined business requirements]
    B[AI coding agent]
    C[Implementation and mathematical proofs]
    D[Independent proof checker]
    E[Accepted implementation]
    F[Rejected proof obligations]

    A --> B
    B --> C
    C --> D
    D -->|Pass| E
    D -->|Fail| F
    F --> B
```

## Repository structure

    experiments/
        profit/
        bank-transfer/
        python-baseline/
        codex/
    docs/
    scripts/
    requirements.txt

The evidence directories contain recorded verification
outputs and selected mutation artifacts.

## Reproduce the experiments

Clone this repository and install Python dependencies:

    python3 -m venv .venv
    source .venv/bin/activate
    pip install -r requirements.txt

Run the Python baseline:

    cd experiments/python-baseline
    pytest -q test_bank.py test_properties.py
    python verify_z3.py
    bash mutation-test.sh

To reproduce the AnTT experiments, obtain the upstream
Rattle repository:

https://github.com/anthropics/rattle

Use the source revision recorded in:

    docs/antt-source-commit.txt

Follow the upstream AnTT build instructions.

Ensure the antt executable is available on PATH.

From the root of this research repository:

    bash scripts/configure-antt.sh /path/to/rattle/antt

Run the AnTT bank transfer experiment:

    cd experiments/bank-transfer
    antt check --no-cache src
    bash mutation-test.sh

Run the Codex-generated implementation:

    cd ../codex
    antt check --no-cache src
    bash mutation-test.sh

Mutation scripts regenerate evidence files. Preserve
the original recorded evidence before rerunning.

## Key findings

- AI coding agents can generate mathematical proofs
  alongside implementation logic.
- Independent proof checking can reject implementations
  that violate specified financial invariants.
- Existing SMT solvers provide powerful verification
  capabilities for arithmetic business logic.
- Verification effectiveness depends on specification quality.
- Testing and formal verification are complementary.

## Research limitations

- This is a small exploratory study.
- The experiments model mathematical financial logic,
  not production banking infrastructure.
- The models do not address concurrency, database
  atomicity, authorization, or fixed-width overflow.
- AnTT native arithmetic extensions are part of the
  trusted verification base.
- The full Rattle compiler was not evaluated.
- Z3 verifies the modeled arithmetic functions rather
  than every runtime branch of the Python application.
- AI agent development time was not fully recorded.
- Agent workspace isolation was not independently enforced.
- Claude Code evaluation is pending.
- Mutation detection percentages apply only to the
  selected scenarios.

## Future work

- Independent Claude Code comparison
- Repeated AI agent trials
- Statistically controlled performance measurements
- More complex financial invariants
- SQL transformation verification
- Data pipeline and reconciliation verification
- Full Rattle compiler evaluation

## Acknowledgments

This research uses Anthropic's publicly available
Rattle and AnTT research software, OpenAI Codex,
Z3, Pytest, and Hypothesis.

This is an independent experimental project and is
not affiliated with or endorsed by these organizations.
