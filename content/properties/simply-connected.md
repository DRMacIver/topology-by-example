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

In a simply connected space any two paths with the same endpoints are homotopic, so anything that depends only on the homotopy class of a path depends only on its endpoints. Every [contractible](../theorems/contractible-implies-simply-connected.md) space is simply connected. The converse fails for the [sphere](../spaces/sphere/index.md), whose higher homotopy does not vanish. The [circle](../spaces/circle/index.md) is path connected but not simply connected. A simply connected space has [trivial first homology](../theorems/simply-connected-implies-trivial-first-homology.md).
