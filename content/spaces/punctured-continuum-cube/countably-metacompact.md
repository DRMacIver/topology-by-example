---
value: false
status: lean
lean: TopologyByExample.PuncturedContinuumCube.not_countablyMetacompactSpace
---
The [diagonal sequence line](../diagonal-sequence-line/index.md) $D$
has a base of [compact open sets](../diagonal-sequence-line/locally-compact.md),
one for each point and each natural number. Index this family by $I$,
writing it as $(B_i)_{i\in I}$. Each $B_i$ is clopen in the one-point
compactification $\alpha D$, since it is open in the open subspace $D$
and compact in the Hausdorff space $\alpha D$.

The map $\alpha D\to I^I$ with coordinates $\mathbf{1}_{B_i}$ is continuous.
The base separates distinct points of $D$ and distinguishes each point
of $D$ from infinity. Hence this map is injective and, by compactness,
is an embedding with closed image. Infinity maps to zero. Thus deleting
zero leaves a closed copy of $D$ in $X$. Since
[countable metacompactness passes to closed subspaces](../../theorems/closed-subspace-countably-metacompact.md)
and [fails on $D$](../diagonal-sequence-line/countably-metacompact.md),
it fails on $X$. $\blacksquare$
