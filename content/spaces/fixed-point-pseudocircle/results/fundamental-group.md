---
name: The fundamental group is infinite cyclic
order: 2
status: lean
lean: TopologyByExample.FixedPointPseudocircle.fundamentalGroup
---
## Statement

At every basepoint the fundamental group of the
[enlarged pseudocircle](../index.md) is isomorphic to $\mathbb Z$.

## Proof

Let $i$ be the inclusion of the central pseudocircle $C$ and let $r$
fix $C$ and send every $t_s$ to $a_0$. The restriction of $r$ to each
separable subspace is [continuous](../../../theorems/cocountable-copies-projection.md).
Indeed, a countable dense subset of such a subspace contains all its
isolated points $t_s$. To realise the inverse image of an open subset
of $C$ on this subspace, include every $t_s$ if the open set contains
$a_0$, and otherwise omit just the $t_s$ in the subspace.

Fix a basepoint in $C$. The interval and the square are separable,
so composition with $r$ takes loops to loops and based homotopies to
based homotopies. Since $ri$ is the identity, the homomorphism induced
by $i$ is injective. For surjectivity, given a loop $\gamma$, use
$\gamma$ until the last instant of a homotopy and $ir\gamma$ at the
last instant. This fixes the basepoint. To check continuity at the
last instant, if an open set contains $ir\gamma(t)$, it contains
$ir\gamma(s)$ for all $s$ near $t$, hence also $\gamma(s)$.

Thus inclusion induces an isomorphism. The
[fundamental group of $C$](../../pseudocircle/results/fundamental-group.md)
is infinite cyclic. By [path connectedness](../path-connected.md),
changing the basepoint gives the same conclusion throughout the space.
$\blacksquare$
