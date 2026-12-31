---
name: 'Torsion-free $\pi_1$ in dimension at most one under simply connected neighbourhoods and countable metacompactness and a $\sigma$-locally finite network'
kind: implication
hypotheses: [dim-at-most-one, weakly-locally-simply-connected, countably-metacompact, sigma-locally-finite-network]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.torsionFree_fundamental
lean_proof: >-
  @TopologyByExample.LiftedGroups.torsionFree_fundamental X t
  (@TopologyByExample.LiftedGroups.network X t h1 h3 h4
  (@TopologyByExample.LiftedGroups.weak X t h2))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md)
and has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Assume also that $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
Then all its [fundamental groups are torsion-free](../properties/torsion-free-fundamental-group.md).

## Proof

Countable metacompactness and the network give
[compact point closures](countably-metacompact-network-compact-point-closures.md).

Inside a simply connected neighbourhood choose an open neighbourhood.
Two paths there with the same endpoints are homotopic relative to their
endpoints in the larger neighbourhood, hence in $X$.

Consequently the fundamental groups admit
[partial lifts through a free group](order-two-partial-lifts-compact-point-closures.md).
If $g^n=1$ with $n>0$, lift the table on $\{1,g,\ldots,g^n\}$.
The lift of $1$ is idempotent, hence the identity. The lift of $g$
therefore has trivial $n$th power. As the free group is torsion-free,
this lift is trivial, so $g=1$. $\blacksquare$
