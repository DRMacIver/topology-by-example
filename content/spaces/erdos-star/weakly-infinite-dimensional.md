---
value: false
status: lean
lean: TopologyByExample.ErdosStar.not_weaklyInfiniteDimensional
---
Fix $b\in E\setminus\{p\}$. The points $q(b,z,0)$ for $z\in R$ form
a closed copy of $R$. Indeed, the [star metric](index.md) restricts there
to the metric of $R$ truncated at $2d_E(b,p)>0$. This preserves both the
topology and completeness, so the copy is closed.

Weak infinite dimensionality passes to closed subspaces. Any sequence
of pairs of disjoint closed subsets of the subspace is also such a
sequence in the whole space. Restricting the corresponding partitions
and their complementary open sets to the subspace gives partitions
whose common intersection is still empty. But $R$ is
[not weakly infinite-dimensional](../rsw-space/weakly-infinite-dimensional.md).
$\blacksquare$
