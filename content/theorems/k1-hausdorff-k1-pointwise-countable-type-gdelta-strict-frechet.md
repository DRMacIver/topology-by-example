---
name: 'Strict Fréchet selection in $k_1$-Hausdorff $k_1$-spaces of pointwise countable type with $G_\delta$ points'
kind: implication
hypotheses: [k1-hausdorff, k1-space, pointwise-countable-type, gdelta-points]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.AlphaNetwork.strict
---
## Statement

Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md)
[$k_1$-space](../properties/k1-space.md) of
[pointwise countable type](../properties/pointwise-countable-type.md)
with [$G_\delta$ points](../properties/gdelta-points.md) is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

The compact subspaces are Hausdorff with $G_\delta$ points and
therefore [first countable](pointwise-countable-type-gdelta-points-first-countable.md).
Indeed each is a witness to its own pointwise countable type.
So the compact subspaces are
[strictly Fréchet–Urysohn](first-countable-implies-strictly-frechet-urysohn.md).
Apply the [strict Fréchet compact subspace test](pointwise-countable-type-compact-strict-frechet-test.md).
$\blacksquare$
