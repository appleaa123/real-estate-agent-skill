#!/bin/bash
# Decision Support: TRESA Offer Transparency

echo "--- OFFER TRANSPARENCY DECISION TREE ---"

read -p "Number of competing offers: " offer_count
read -p "Highest offer price ($): " top_price
read -p "Second highest offer price ($): " second_price

gap=$((top_price - second_price))

if [ $gap -le 5000 ]; then
    echo "PLAYBOOK: 'Close Gap' detected. Recommendation: DISCLOSE price to both parties to trigger second-round bidding."
elif [ $top_price -lt 950000 ]; then
    echo "PLAYBOOK: 'Low-Ball' detected. Recommendation: KEEP BLIND to prevent anchoring at a lower price point."
else
    echo "PLAYBOOK: Standard gap. Recommendation: TRADITIONAL CONFIDENTIALITY unless specific seller strategy dictates otherwise."
fi
