---
name: Productive Lindelöfness gives Lindelöf finite powers
kind: implication
hypotheses: [productively-lindelof]
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ProductivelyLindelof.omega
---
## Statement

Every [productively Lindelöf](../properties/productively-lindelof.md) space is [ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

Apply the definition successively, starting from the one-point space.
This gives Lindelöfness of every finite power. The
[finite power criterion](omega-lindelof-finite-powers.md) gives the result. $\blacksquare$
