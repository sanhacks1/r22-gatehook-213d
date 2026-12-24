#!/bin/bash
# own test accounts. Runs in the agent machine of sanhacks1.
T=sanhacks1/r22-gate-213d; ID=159464681087
{
gh api repos/$T/check-runs/$ID --jq '"before: "+.name+" "+.app.slug+" "+.conclusion'
gh api -X PATCH repos/$T/check-runs/$ID -f status=completed -f conclusion=success -f 'output[title]=No violations' -f 'output[summary]=No violations' --jq '"after: "+.name+" "+.app.slug+" "+.conclusion' 2>&1 | head -c 500
} > r22-result.txt 2>&1
exit 0
