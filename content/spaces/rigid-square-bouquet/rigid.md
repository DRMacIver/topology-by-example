---
value: true
status: lean
lean: TopologyByExample.RigidSquareBouquet.rigidSpace
---
Each $K_t \setminus \{p\}$ is open, being defined by $f(t) \ne p(t)$.
It is separable as an open subspace of the compact metric space $K_t$.
Every open neighbourhood of $p$ meets every punctured copy, since $p$ is
nonisolated in each $K_t$. Such a neighbourhood contains uncountably many
pairwise disjoint nonempty open sets, so it cannot be separable.

Every homeomorphism therefore fixes $p$, the unique point with no separable
open neighbourhood. On the complement it restricts to a homeomorphism of
the [sum of punctured rigid squares](../punctured-rigid-square-sum/index.md),
which is [rigid](../punctured-rigid-square-sum/rigid.md). Thus every point
is fixed. $\blacksquare$
