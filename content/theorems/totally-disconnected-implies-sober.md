---
name: Every totally disconnected space is sober
kind: implication
hypotheses: [totally-disconnected]
conclusion: sober
status: lean
lean: TopologyByExample.SizeTwoGapResolutions.soberSpace_of_totallyDisconnected
---
## Statement

Every [totally disconnected](../properties/totally-disconnected.md) space is [sober](../properties/sober.md).

## Proof

Any two topologically indistinguishable points form a connected subset and hence coincide, so the space is $T_0$. Every irreducible closed set is connected and therefore a singleton, which is the closure of its unique point. $\blacksquare$
