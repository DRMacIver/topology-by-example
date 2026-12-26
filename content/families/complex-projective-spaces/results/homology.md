---
name: The homology of complex projective space
status: lean
lean: TopologyByExample.BlowUp.CP.homology
order: 1
---
## Statement

For every commutative ring $R$ the positive-degree homology
$H_j(\mathbb{CP}^n;R)$ is free on one generator in each even
degree through $2n$, and zero otherwise.

## Proof

The [cell structure](../values/cw.md) has one cell in each even degree
from zero to $2n$ and none in odd degree. Every cellular differential
therefore vanishes. $\blacksquare$
