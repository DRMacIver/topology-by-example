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

A $k_2$-space is determined by the continuous maps into it from compact Hausdorff spaces. This is the version of compact generation most used in algebraic topology, because it is meaningful without separation axioms. Together with the [weak Hausdorff](../theorems/k2-space-weak-hausdorff-implies-cgwh.md) property it defines the [compactly generated weak Hausdorff](cgwh.md) spaces. It lies between the other two versions: every [$k_3$-space](../theorems/k3-space-implies-k2-space.md) is a $k_2$-space, and every $k_2$-space is a [$k_1$-space](../theorems/k2-space-implies-k1-space.md). Every [sequential](../theorems/sequential-implies-k2-space.md) space is a $k_2$-space.
