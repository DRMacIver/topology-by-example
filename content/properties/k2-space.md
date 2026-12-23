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

## Motivation

A $k_2$-space is the standard notion of a compactly generated space in algebraic topology and category theory, where closed sets are detected by continuous maps from compact Hausdorff spaces. Together with [weak Hausdorff](weak-hausdorff.md) or [$k_2$-Hausdorff](k2-hausdorff.md) spaces, $k_2$-spaces form a cartesian closed category in which products and function spaces behave well. Every [$k_3$-space](k3-space.md) is a $k_2$-space, and every $k_2$-space is a [$k_1$-space](k1-space.md), with all three notions coinciding for [Hausdorff](t2.md) spaces.
