---
name: Singular homology in the uniquely homogeneous extension
kind: general
concerns:
  properties: [uniquely-homogeneous, torsion-free-homology, trivial-first-homology]
status: lean
lean: TopologyByExample.RigidStarTree.homology_split
---
## Statement

For a nonempty $T_1$ space $X$, let $i:X\to E(X)$ denote the inclusion
in the [uniquely homogeneous extension](uniquely-homogeneous-extension.md).
For each commutative ring $R$ and each $n\ge0$, the induced map
$$
i_*:H_n(X;R)\longrightarrow H_n(E(X);R)
$$
has an $R$-linear left inverse.

## Proof

Each standard simplex is connected and first-countable. Thus
composition with the return map $r$ takes singular simplices in
$E(X)$ to singular simplices in $X$. This commutes with all face
and degeneracy maps, and composing with $i$ and then with $r$
recovers every original simplex. Applying the chain complex functor
with coefficients in $R$ and passing to homology gives the desired
left inverse. $\blacksquare$
