---
name: Compact neighbourhood closures in countable dimension under countably many homeomorphisms and core compactness
kind: implication
hypotheses: [countably-metacompact, pseudonormal, core-compact, countable-dimensional, countable-homeomorphism-group]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.core_dim_countable
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md),
[pseudonormal](../properties/pseudonormal.md) and
[core-compact](../properties/core-compact.md).
Suppose $X$ is [countable-dimensional](../properties/countable-dimensional.md)
and has
only [countably many homeomorphisms](../properties/countable-homeomorphism-group.md).
Then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point closure contains a
[closed class of indistinguishable points](countably-metacompact-closed-classes.md).
In each class, fix a point and interchange it with any member of
the class. These permutations preserve every open set, so distinct
members give distinct homeomorphisms.
Thus each of these classes is at most countable. The
[shrinking argument for core-compact spaces](countable-closed-classes-pseudonormal-core-compact.md)
now gives an open neighbourhood with compact closure at every point. $\blacksquare$
