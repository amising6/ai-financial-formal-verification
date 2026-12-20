#!/usr/bin/env bash

mkdir -p evidence

cp bank.py evidence/original-bank.py.txt
cp verify_z3.py evidence/original-z3.py.txt

restore() {
    cp evidence/original-bank.py.txt bank.py
    cp evidence/original-z3.py.txt verify_z3.py
}

trap restore EXIT

run_check() {
    name="$1"
    tool="$2"
    shift 2

    echo "--- $tool ---"

    { time "$@"; } > "evidence/$name-$tool.log" 2>&1

    status=$?

    cat "evidence/$name-$tool.log"

    echo "Exit status: $status" \
        | tee -a "evidence/$name-$tool.log"

    echo "$name,$tool,$status" >> evidence/results.csv
}

run_test() {
    name="$1"

    echo ""
    echo "===== $name ====="

    cp bank.py "evidence/$name-bank.py.txt"
    cp verify_z3.py "evidence/$name-z3.py.txt"

    run_check "$name" pytest \
        python -m pytest -q test_bank.py

    run_check "$name" hypothesis \
        python -m pytest -q test_properties.py

    run_check "$name" z3 \
        python verify_z3.py

    restore
}

echo "scenario,tool,exit_status" > evidence/results.csv

# Correct implementation
run_test "01-correct"

# Double credit
sed -i 's/return balance + amount$/return balance + amount + amount/' bank.py
run_test "02-double-credit"

# Missing credit
sed -i 's/return balance + amount$/return balance/' bank.py
run_test "03-missing-credit"

# Incorrect debit
sed -i 's/return balance - amount$/return balance + amount/' bank.py
run_test "04-incorrect-debit"

# Missing sufficient-funds validation
sed -i '/^    if amount > sender:$/,+1d' bank.py
sed -i '/^    amount <= sender$/d' verify_z3.py
run_test "05-missing-precondition"

echo ""
echo "===== FINAL SUMMARY ====="

cat evidence/results.csv
