---
name: Continuous maps between disjoint subspaces have countable range
kind: general
concerns: {properties: [rigid, countable-sets-closed]}
status: lean
lean: TopologyByExample.ProjectiveFree.countable_between
---
## Statement

Let $X$ be a [tree with marker coordinates](souslin-marker-control-of-pairs.md)
with second-countable colour space, where the underlying
tree [reflects pairs](diamond-binary-tree-reflecting-pairs.md).
Every continuous map between disjoint subspaces of $X$ has
countable range.

## Proof

After composing with the inclusion of the target into $X$,
every point of the domain is moved. Apply the
[countable image bound](souslin-marker-countable-moved-image.md). $\blacksquare$
