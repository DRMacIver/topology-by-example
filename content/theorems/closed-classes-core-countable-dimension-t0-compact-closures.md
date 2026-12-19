---
name: Compact neighbourhood closures in countable dimension under the T₀ axiom and core compactness
kind: implication
hypotheses: [countably-metacompact, pseudonormal, core-compact, countable-dimensional, t0]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.core_dim_t0
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md),
[pseudonormal](../properties/pseudonormal.md) and
[core-compact](../properties/core-compact.md).
Suppose $X$ is [countable-dimensional](../properties/countable-dimensional.md)
and has
the [$T_0$ property](../properties/t0.md).
Then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point closure contains a
[closed class of indistinguishable points](countably-metacompact-closed-classes.md).
In a $T_0$ space each class consists of a single point.
Thus each of these classes is at most countable. The
[shrinking argument for core-compact spaces](countable-closed-classes-pseudonormal-core-compact.md)
now gives an open neighbourhood with compact closure at every point. $\blacksquare$
