---
name: 'A single selection at zero positions'
order: 21
status: lean
lean: TopologyByExample.ColumnSequences.Data.finiteTest_zero_iff
---
## Statement

If all positions are zero, avoidance holds for every finite selection
if and only if the heights have a common eventual bound.

## Proof

*Sufficiency.* Take $U_n=K_n$ for all $n$ and use the common bound
as cutoff function.

*Necessity.* Use $D_n=\{0\}$ for each $n$. Since every position lies
in $D_n$, the cutoff function obtained by avoidance eventually bounds
all heights. $\blacksquare$
