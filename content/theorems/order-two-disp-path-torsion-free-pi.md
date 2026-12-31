---
name: 'Torsion-free $\pi_1$ in dimension at most one under local path connectedness and semilocal simple connectedness and countable metacompactness and a countable dispersion set'
kind: implication
hypotheses: [dim-at-most-one, locally-path-connected, semilocally-simply-connected, countably-metacompact, has-countable-dispersion-set]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.torsionFree_fundamental
lean_proof: >-
  @TopologyByExample.LiftedGroups.torsionFree_fundamental X t
  (@TopologyByExample.LiftedGroups.dispersion X t h1 h4 h5
  (@TopologyByExample.LiftedGroups.path X t h2 h3))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md)
and has a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Assume also that $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
Then all its [fundamental groups are torsion-free](../properties/torsion-free-fundamental-group.md).

## Proof

The dispersion set and countable metacompactness in finite dimension
give [compact point closures](finite-dimension-dispersion-compact-point-closures.md).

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
