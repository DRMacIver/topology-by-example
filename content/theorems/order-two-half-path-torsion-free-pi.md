---
name: 'Torsion-free $\pi_1$ in dimension at most one under local path connectedness and semilocal simple connectedness and $T_{1/2}$'
kind: implication
hypotheses: [dim-at-most-one, locally-path-connected, semilocally-simply-connected, t-half]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.torsionFree_fundamental
lean_proof: >-
  @TopologyByExample.LiftedGroups.torsionFree_fundamental X t
  (@TopologyByExample.LiftedGroups.half X t h1 h4
  (@TopologyByExample.LiftedGroups.path X t h2 h3))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is a [$T_{1/2}$ space](../properties/t-half.md).
Assume also that $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
Then all its [fundamental groups are torsion-free](../properties/torsion-free-fundamental-group.md).

## Proof

Every point [specialises to a closed point](t-half-closed-specialisations.md).
The dimension bound therefore gives
[compact point closures](finite-dimensional-compact-point-closures.md).

At each point choose a path connected open neighbourhood in which
loops based at that point contract in $X$. Conjugation by paths to the
centre gives the same conclusion at every basepoint in the neighbourhood.
Thus parallel paths there are homotopic relative to their endpoints in $X$.

Consequently the fundamental groups admit
[partial lifts through a free group](order-two-partial-lifts-compact-point-closures.md).
If $g^n=1$ with $n>0$, lift the table on $\{1,g,\ldots,g^n\}$.
The lift of $1$ is idempotent, hence the identity. The lift of $g$
therefore has trivial $n$th power. As the free group is torsion-free,
this lift is trivial, so $g=1$. $\blacksquare$
