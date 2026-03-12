#!/bin/bash
export OPENAI_API_KEY=$OPENAI_API_KEY
# launch-5runs.sh — Run 5 independent research campaigns
#
# Total estimated cost: ~$10 ($2 budget per run)
# Each run: 3 threads × 8 turns max
#
# Usage: ./launch-5runs.sh [budget_per_run]
#   Default budget: $2 per run ($10 total)

BUDGET=${1:-2}
SEED="seed.txt"
AGENT="multi-agent.py"
TURNS=8

echo "============================================"
echo "  5-RUN RESEARCH CAMPAIGN"
echo "  Budget per run: \$$BUDGET"
echo "  Total budget: \$$(echo "$BUDGET * 5" | bc)"
echo "  Turns per thread: $TURNS"
echo "============================================"
echo ""

# --- Run 1: Prove the conjecture (or find obstruction) ---
echo "[RUN 1/5] PROVE IT — theorist/computer/critic"
echo "  Goal: prove eta(C_p^3) = 8(p-1)+1 or find obstruction"
echo "  Threads: theorist (no compute), computer, critic"
python $AGENT --prove run1-goal.txt --seed $SEED --arch team \
  --threads run1-prove.json --budget $BUDGET --max-turns $TURNS
echo ""
echo "  [RUN 1 COMPLETE]"
echo ""

# --- Run 2: Break it at p=7 ---
echo "[RUN 2/5] BREAK IT AT p=7 — searcher/analyst/verifier"
echo "  Goal: compute eta(C_7^3) or bracket it"
echo "  Threads: searcher, analyst, verifier (all compute)"
python $AGENT --prove run2-goal.txt --seed $SEED --arch team \
  --threads run2-break7.json --budget $BUDGET --max-turns $TURNS
echo ""
echo "  [RUN 2 COMPLETE]"
echo ""

# --- Run 3: What's the real formula? ---
echo "[RUN 3/5] FIND THE FORMULA — computer/pattern/theorist"
echo "  Goal: collect data, identify correct formula"
echo "  Threads: computer, pattern finder, theorist"
python $AGENT --prove run3-goal.txt --seed $SEED --arch team \
  --threads run3-formula.json --budget $BUDGET --max-turns $TURNS
echo ""
echo "  [RUN 3 COMPLETE]"
echo ""

# --- Run 4: Alternative constructions for p=7 ---
echo "[RUN 4/5] CONSTRUCT FOR p=7 — algebraic/nonuniform/dfs"
echo "  Goal: longest sequence in C_7^3"
echo "  Threads: algebraic, non-uniform, DFS (all compute)"
python $AGENT --prove run4-goal.txt --seed $SEED --arch team \
  --threads run4-construct7.json --budget $BUDGET --max-turns $TURNS
echo ""
echo "  [RUN 4 COMPLETE]"
echo ""

# --- Run 5: Structural classification ---
echo "[RUN 5/5] CLASSIFY EXTREMALS — classifier/geometer/theorist"
echo "  Goal: enumerate GL-orbits of extremal supports"
echo "  Threads: classifier, geometer, theorist"
python $AGENT --prove run5-goal.txt --seed $SEED --arch team \
  --threads run5-structure.json --budget $BUDGET --max-turns $TURNS
echo ""
echo "  [RUN 5 COMPLETE]"
echo ""

echo "============================================"
echo "  ALL 5 RUNS COMPLETE"
echo "  Check team-*-brief files for summaries"
echo "  Check team-*-log files for full transcripts"
echo "============================================"

# Summary
echo ""
echo "Quick summary of outputs:"
for f in team-*-brief; do
  if [ -f "$f" ]; then
    echo "--- $f ---"
    tail -20 "$f"
    echo ""
  fi
done

