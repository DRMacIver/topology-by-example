---
name: Powerful Lindelöfness gives Lindelöf finite powers
kind: implication
hypotheses: [powerfully-lindelof]
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.PowerfullyLindelof.omega
---
## Statement

Every [powerfully Lindelöf](../properties/powerfully-lindelof.md) space is [ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

For a nonempty space every finite power is a continuous image of the
countable power by projection, so is Lindelöf. For the empty space each
finite power has at most one point. Apply the
[finite power criterion](omega-lindelof-finite-powers.md). $\blacksquare$
