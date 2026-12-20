#!/usr/bin/env bash

original=evidence/codex-original.antt.txt

trap 'cp "$original" src/Lib.antt' EXIT

run_test() {
    name="$1"

    echo "===== $name ====="

    antt check --no-cache src \
        > "evidence/$name.log" 2>&1

    status=$?

    cat "evidence/$name.log"
    echo "Exit status: $status" \
        | tee -a "evidence/$name.log"

    cp "$original" src/Lib.antt
}

run_test "01-correct"

# Double receiver credit
sed -i 's/(r + amount)/(r + amount + amount)/' src/Lib.antt
run_test "02-double-credit"

# Missing fee collection
sed -i 's/(f + fee)/f/' src/Lib.antt
run_test "03-missing-fee"

# Incorrect sender debit
sed -i 's/(s - cost)/(s - amount)/' src/Lib.antt
run_test "04-missing-fee-debit"

# Incorrect sufficient funds validation
sed -i 's/leb cost s/leb amount s/' src/Lib.antt
run_test "05-incorrect-validation"

# Rejected transaction changes receiver balance
sed -i 's/cond ok (r + amount) r/cond ok (r + amount) (r + amount)/' src/Lib.antt
run_test "06-rejection-side-effect"

echo "===== SUMMARY ====="
grep "Exit status:" evidence/0*.log
