---
name: Testing strong collectionwise normality on ordinal tails
status: lean
lean: TopologyByExample.ChartOrdinal.tail_iff
order: 50
---
## Statement

The space is [strongly collectionwise normal](../../../properties/strongly-collectionwise-normal.md)
if and only if every choice of $k:\omega_1\to\mathbb N$ satisfies
the following condition. For some countable ordinal $b$, any two
ordinals $x,y\ge b$ belong to a common $B(z,k(z))$.

## Proof

The space is normal, every countable set lies in a countable
clopen initial segment, and its uncountable closed sets intersect.
Apply the [criterion by cocountable squares](../../../theorems/intersecting-closed-sets-strong-collectionwise.md).
Each union $\bigcup_z B(z,k(z))^2$ is a neighbourhood of the
diagonal. Conversely every neighbourhood of the diagonal contains
one of these unions. A subset contains a tail exactly when it
is cocountable. $\blacksquare$
