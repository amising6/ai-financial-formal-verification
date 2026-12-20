#!/usr/bin/env bash

mkdir -p evidence
cp src/Lib.antt evidence/original.antt.txt

trap 'cp evidence/original.antt.txt src/Lib.antt' EXIT

run_test() {
    name="$1"

    echo ""
    echo "===== $name ====="

    cp src/Lib.antt "evidence/$name.antt.txt"

    antt check --no-cache src \
        > "evidence/$name.log" 2>&1

    status=$?
    cat "evidence/$name.log"
    echo "Exit status: $status" | tee -a "evidence/$name.log"

    cp evidence/original.antt.txt src/Lib.antt
}

# Baseline
run_test "01-correct"

# Defect 1: Credit twice
sed -i 's/= balance + amount$/= balance + amount + amount/' src/Lib.antt
run_test "02-double-credit"

# Defect 2: No credit
sed -i 's/= balance + amount$/= balance/' src/Lib.antt
run_test "03-missing-credit"

# Defect 3: Incorrect debit
sed -i 's/= balance - amount$/= balance + amount/' src/Lib.antt
run_test "04-incorrect-debit"

# Defect 4: Remove sufficient funds precondition
sed -i '/^  amount ≤ sender →$/d' src/Lib.antt
sed -i 's/ amount h = omega$/ amount = omega/' src/Lib.antt
run_test "05-missing-precondition"

echo ""
echo "===== FINAL SUMMARY ====="
grep "Exit status:" evidence/*.log

