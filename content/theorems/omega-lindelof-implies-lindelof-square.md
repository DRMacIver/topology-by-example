---
name: The square of an ω-Lindelöf space is Lindelöf
kind: implication
hypotheses: [omega-lindelof]
conclusion: lindelof-square
status: lean
lean: TopologyByExample.LindelofSquare.of_omega
---
## Statement

Every [ω-Lindelöf](../properties/omega-lindelof.md) space has a [Lindelöf square](../properties/lindelof-square.md).

## Proof

Use [Lindelöfness of the finite powers](omega-lindelof-finite-powers.md)
with exponent two. $\blacksquare$
