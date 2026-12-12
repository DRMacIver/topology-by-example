---
name: '$k_2$-space'
aliases: []
role: secondary
cross_ids:
  pi-base: P000141
lean: CompactlyGeneratedSpace X
lean_invariant: TopologyByExample.Homeomorph.compactlyGenerated_iff
forms:
  adjective: 'compactly generated'
  predicate: 'is compactly generated'
  negation: 'is not compactly generated'
  plural: 'are compactly generated'
  plural_negation: 'are not compactly generated'
---
## Definition

A space $X$ is a **$k_2$-space**, or **compactly generated** by maps
from compact Hausdorff spaces, if the following test detects closed sets.
A subset $A$ of $X$ is closed whenever $f^{-1}(A)$ is closed in $K$ for
every [compact](compact.md) [Hausdorff](t2.md) space $K$ and every
continuous map $f : K \to X$.
