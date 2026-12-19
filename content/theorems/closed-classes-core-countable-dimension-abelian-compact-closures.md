---
name: Compact neighbourhood closures in countable dimension under commuting homeomorphisms and core compactness
kind: implication
hypotheses: [countably-metacompact, pseudonormal, core-compact, countable-dimensional, abelian-homeomorphism-group]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.core_dim_abelian
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md),
[pseudonormal](../properties/pseudonormal.md) and
[core-compact](../properties/core-compact.md).
Suppose $X$ is [countable-dimensional](../properties/countable-dimensional.md)
and has
an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point closure contains a
[closed class of indistinguishable points](countably-metacompact-closed-classes.md).
Three points in one class would allow two transpositions sharing
one point. Both would preserve every open set, yet they would fail
to commute.
Thus each of these classes is at most countable. The
[shrinking argument for core-compact spaces](countable-closed-classes-pseudonormal-core-compact.md)
now gives an open neighbourhood with compact closure at every point. $\blacksquare$
