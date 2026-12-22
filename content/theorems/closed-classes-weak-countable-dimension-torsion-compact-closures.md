---
name: Compact neighbourhood closures in countable dimension under a torsion homeomorphism group and weak local compactness
kind: implication
hypotheses: [countably-metacompact, pseudonormal, weakly-locally-compact, countable-dimensional, torsion-homeomorphism-group]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.weak_dim_torsion
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md),
[pseudonormal](../properties/pseudonormal.md) and
[weakly locally compact](../properties/weakly-locally-compact.md).
Suppose $X$ is [countable-dimensional](../properties/countable-dimensional.md)
and has
a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).
Then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point closure contains a
[closed class of indistinguishable points](countably-metacompact-closed-classes.md).
An infinite class would contain distinct points indexed by the integers.
The shift on these points, extended by the identity elsewhere, would
preserve every open set and have infinite order.
Thus each of these classes is at most countable. The
[shrinking argument for weakly locally compact spaces](countable-closed-classes-pseudonormal-weakly-locally-compact.md)
now gives an open neighbourhood with compact closure at every point. $\blacksquare$
