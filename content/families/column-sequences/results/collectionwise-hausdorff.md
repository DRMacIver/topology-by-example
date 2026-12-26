---
name: 'Collectionwise Hausdorffness and finite selections'
order: 10
status: lean
lean: TopologyByExample.ColumnSequences.Data.collectionwiseHausdorff_iff
---
## Statement

The space is [collectionwise Hausdorff](../../../properties/collectionwise-hausdorff.md)
if and only if avoidance holds for every finite selection.

## Proof

*Sufficiency.* Let $E$ be closed and discrete. Each intersection
$D_n=E\cap K_n$ is finite by [compactness](columns.md).
Apply the [separation criterion](compact-selection.md) to obtain
disjoint open sets $W,V$ containing $E\cap Q$ and $Y$, respectively.

The countable discrete set $E\cap Q$ has pairwise disjoint open
neighbourhoods. Indeed, enumerate its points and take a
[clopen neighbourhood](../values/zero-dimensional.md) of each
missing all the others. Subtract the finitely many earlier clopen
neighbourhoods from each one. Intersect the resulting open sets with
$W$. For tips in $E$ use the sets $T_i(0)\cap V$. Finally the terms
in $E$ form a closed set, as does every subset of a closed discrete
set. Remove it from all the neighbourhoods already chosen and use
open singletons for those terms.

*Necessity.* For any finite selection the
[union of its points](finite-parts.md) and the [set of tips](tips.md)
are disjoint closed discrete sets. Their union is closed discrete too.
Group the pairwise disjoint open neighbourhoods of its points into
two open sets and apply the [separation criterion](compact-selection.md). $\blacksquare$
