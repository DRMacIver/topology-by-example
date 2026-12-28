---
name: Regular spaces are quasi-regular
kind: implication
hypotheses: [regular]
conclusion: quasi-regular
status: lean
lean: TopologyByExample.QuasiRegularSpace.of_regular
---
## Statement

Every [regular](../properties/regular.md) space is [quasi-regular](../properties/quasi-regular.md).

## Proof

Take a point in a nonempty open set $U$. Regularity provides an open neighbourhood
of that point whose closure lies in $U$. $\blacksquare$
