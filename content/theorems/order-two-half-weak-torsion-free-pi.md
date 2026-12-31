---
name: 'Torsion-free fundamental groups in $T_{1/2}$ spaces of dimension at most one with simply connected neighbourhoods'
kind: implication
hypotheses: [dim-at-most-one, weakly-locally-simply-connected, t-half]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.torsionFree_fundamental
lean_proof: >-
  @TopologyByExample.LiftedGroups.torsionFree_fundamental X t
  (@TopologyByExample.LiftedGroups.half X t h1 h3
  (@TopologyByExample.LiftedGroups.weak X t h2))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is a [$T_{1/2}$ space](../properties/t-half.md).
Assume also that $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
Then all its [fundamental groups are torsion-free](../properties/torsion-free-fundamental-group.md).

## Proof

Every point [specialises to a closed point](t-half-closed-specialisations.md).
The dimension bound therefore gives
[compact point closures](finite-dimensional-compact-point-closures.md).

Inside a simply connected neighbourhood choose an open neighbourhood.
Two paths there with the same endpoints are homotopic relative to their
endpoints in the larger neighbourhood, hence in $X$.

Consequently the fundamental groups admit
[partial lifts through a free group](order-two-partial-lifts-compact-point-closures.md).
If $g^n=1$ with $n>0$, lift the table on $\{1,g,\ldots,g^n\}$.
The lift of $1$ is idempotent, hence the identity. The lift of $g$
therefore has trivial $n$th power. As the free group is torsion-free,
this lift is trivial, so $g=1$. $\blacksquare$
