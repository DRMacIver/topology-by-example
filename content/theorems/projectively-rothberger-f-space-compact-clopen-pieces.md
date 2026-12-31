---
name: Finite clopen algebras on compact pieces of projectively Rothberger F-spaces
kind: general
concerns:
  properties: [pseudonormal, t0, f-space, projectively-rothberger, countably-many-clopen-sets]
status: lean
lean: TopologyByExample.PseudonormalSpace.finite_clopens_of_compact_clopen
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md)
[$T_0$](../properties/t0.md) [F-space](../properties/f-space.md)
which is [projectively Rothberger](../properties/projectively-rothberger.md).
Each nonempty compact clopen subspace $H$ of $X$ has only finitely
many clopen sets.

## Proof

Retract $X$ onto $H$ by sending $X\setminus H$ to one point of $H$.
The retraction is continuous, so $H$ is projectively Rothberger. As
a compact space it is also
[projectively σ-compact](sigma-compact-implies-projectively-sigma-compact.md).
Together these imply that $H$ is
[functionally countable](projectively-sigma-compact-projectively-rothberger-implies-functionally-countable.md).

The retraction also shows that $H$ is an F-space. Indeed, two disjoint
cozero sets in $H$ pull back to disjoint cozero sets in $X$. Their
closures are disjoint, and restricting these closures to $H$ gives
disjoint closed sets containing the original cozero sets.

Being closed in $X$, the subspace $H$ is pseudonormal. Hence it is
[normal by compactness and $T_0$](closed-point-bumps-pseudonormal.md)
and therefore an [F-space in the zero-set sense](normal-f-space-implies-zero-set-f-space.md).
Now $H$ is pseudocompact by compactness, so its clopen algebra
[is finite](pseudocompact-functionally-countable-zero-set-f-space-finite-clopens.md).
$\blacksquare$

For $x\in H$, intersect the finitely many clopen neighbourhoods of
$x$ in $H$. Their intersection is clopen in $X$ and lies inside every
clopen neighbourhood of $x$ in $X$, since each has a clopen trace on $H$.
