---
name: Compact neighbourhood closures in countable dimension under local countability and core compactness
kind: implication
hypotheses: [countably-metacompact, pseudonormal, core-compact, countable-dimensional, locally-countable]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.core_dim_local
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md),
[pseudonormal](../properties/pseudonormal.md) and
[core-compact](../properties/core-compact.md).
Suppose $X$ is [countable-dimensional](../properties/countable-dimensional.md)
and has
a [countable neighbourhood at each point](../properties/locally-countable.md).
Then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point closure contains a
[closed class of indistinguishable points](countably-metacompact-closed-classes.md).
Every neighbourhood of a point contains its entire class. In
particular a countable neighbourhood bounds the size of the class.
Thus each of these classes is at most countable. The
[shrinking argument for core-compact spaces](countable-closed-classes-pseudonormal-core-compact.md)
now gives an open neighbourhood with compact closure at every point. $\blacksquare$
