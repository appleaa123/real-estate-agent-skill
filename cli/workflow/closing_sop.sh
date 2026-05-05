#!/bin/bash
# SOP Checkpoint: Contract to Closing [37, 17, 19]

echo "--- CLOSING SOP CHECKLIST ---"

steps=(
  "Won Deal converted to Master Checklist (Step 1)"
  "Document Ownership assigned (Listing vs. Buyer Agent) (Step 2)"
  "Milestone Dependencies set (Survey triggers after Title) (Step 3)"
  "Repair receipts/invoices gathered from licensed pros"
  "GDS/TDS stress test re-verified (4.5% rate floor)"
  "Final Walkthrough confirmed (all inclusions present)"
)

for step in "${steps[@]}"; do
  read -p "CHECKPOINT: $step. Completed? (y/n): " status
  if [ "$status" != "y" ]; then
    echo "WARNING: Transaction stall risk. Complete $step before proceeding."
  fi
done

echo "TRANSACTION SECURE: Proceed to legal closing."
