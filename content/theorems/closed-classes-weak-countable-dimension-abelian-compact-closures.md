---
name: Compact neighbourhood closures in countable dimension under commuting homeomorphisms and weak local compactness
kind: implication
hypotheses: [countably-metacompact, pseudonormal, weakly-locally-compact, countable-dimensional, abelian-homeomorphism-group]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.weak_dim_abelian
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md),
[pseudonormal](../properties/pseudonormal.md) and
[weakly locally compact](../properties/weakly-locally-compact.md).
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
[shrinking argument for weakly locally compact spaces](countable-closed-classes-pseudonormal-weakly-locally-compact.md)
now gives an open neighbourhood with compact closure at every point. $\blacksquare$
