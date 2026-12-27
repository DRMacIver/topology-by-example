---
name: H-closed
role: secondary
counted: false
lean: (TopologyByExample.HClosedSpace X)
lean_invariant: TopologyByExample.HClosedSpace.invariant
forms:
  adjective: H-closed
  predicate: is H-closed
  negation: is not H-closed
  plural: are H-closed
  plural_negation: are not H-closed
---
## Definition

A space $X$ is **H-closed** if it is [Hausdorff](t2.md) and [quasi-H-closed](quasi-h-closed.md).
Thus every open cover of $X$ has a finite subfamily whose closures cover $X$.

## Motivation

Among Hausdorff spaces the H-closed spaces are exactly those that are
[closed in every Hausdorff space containing them](../theorems/h-closed-embeddings.md).
Even a continuous map into a Hausdorff space has
[closed image](../theorems/quasi-h-closed-closed-images.md).
For [regular spaces](../theorems/regular-quasi-h-closed-implies-compact.md)
the covering condition gives compactness.
