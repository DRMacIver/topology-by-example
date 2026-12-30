---
name: Open maps, injections and surjections of a tree reflecting pairs
kind: general
concerns: {properties: [rigid, has-isolated-point]}
status: lean
lean: TopologyByExample.ProjectiveFree.identity
---
## Statement

Let $X$ be a [tree with marker coordinates](souslin-marker-control-of-pairs.md)
with second-countable colour space, where the underlying
tree [reflects pairs](diamond-binary-tree-reflecting-pairs.md).
Every continuous self-map of $X$ that is open, injective or
surjective is the identity.

## Proof

Each nonempty open set is uncountable. Inside it, forcing
the finitely many bit conditions gives a cone restricted to a
nonempty colour neighbourhood. One colour in that neighbourhood
occurs on the cone at unboundedly many heights.

Suppose $f$ moves a point. The moved set $M$ is nonempty and
open, and $f[M]$ is [countable](souslin-marker-countable-moved-image.md).
Thus $f$ cannot be open or injective. If it were surjective,
every point of $M$ would be the image of a point of $M$,
again a contradiction. $\blacksquare$
