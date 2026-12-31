---
name: '$G_\delta$ points give $\alpha_1$ in $k_1$-Hausdorff spaces of pointwise countable type'
kind: implication
hypotheses: [k1-hausdorff, pointwise-countable-type, gdelta-points]
conclusion: alpha-1
status: lean
lean: TopologyByExample.AlphaNetwork.one
---
## Statement

Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
with [$G_\delta$ points](../properties/gdelta-points.md) has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Every compact subspace is Hausdorff and inherits $G_\delta$ points.
Since it witnesses its own pointwise countable type, it is
[first countable](pointwise-countable-type-gdelta-points-first-countable.md)
and thus has [$\alpha_1$](first-countable-implies-alpha-1.md).
Use the [compact subspace test](pointwise-countable-type-compact-alpha-test.md).
$\blacksquare$
