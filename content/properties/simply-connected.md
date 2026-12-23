---
name: Simply connected
aliases: [$1$-connected]
role: secondary
lean: SimplyConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.simplyConnectedSpace_iff
forms:
  adjective: simply connected
  predicate: is simply connected
  negation: is not simply connected
  plural: are simply connected
  plural_negation: are not simply connected
---
## Definition

A space $X$ is **simply connected** if it is nonempty,
[path connected](path-connected.md), and every pair of paths in $X$ with the
same endpoints is homotopic relative to the endpoints; equivalently, $X$ is
nonempty, path connected, and its fundamental group $\pi_1(X, x)$ is trivial at
every point $x \in X$.

In particular, every [contractible](contractible.md) space is simply connected,
while the empty space is not simply connected.

## Motivation

Simple connectedness is the central homotopy condition of elementary algebraic topology, expressing that a [path-connected](path-connected.md) space has no one-dimensional holes. It is strictly weaker than [contractibility](contractible.md)—the $2$-sphere $S^2$ is simply connected without being contractible—yet strong enough to ensure that covering spaces are trivial and that paths between two points are unique up to homotopy. Simply connected spaces also serve as universal covers for [semilocally simply connected](semilocally-simply-connected.md) locally path-connected spaces.
