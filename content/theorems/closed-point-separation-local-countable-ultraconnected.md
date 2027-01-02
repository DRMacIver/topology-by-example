---
name: 'Common specialisations in connected locally countable spaces with closed compact neighbourhoods'
kind: implication
hypotheses: [countable-closed-point-separation, locally-relatively-compact, connected, locally-countable]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.ultra_of_locallyCountable
---
## Statement

Let $X$ be a [connected](../properties/connected.md),
[locally countable](../properties/locally-countable.md), [locally relatively compact](../properties/locally-relatively-compact.md)
space with [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
Then $X$ is [ultraconnected](../properties/ultraconnected.md).

## Proof

Write $Q$ for the quotient and $Y$ for its Hausdorff subspace of
closed points. The [closed specialisation map](closed-point-separation-local-retraction.md)
is a continuous retraction $Q\to Y$. Thus $Y$ is connected and has
compact neighbourhoods. Indeed the image of a compact neighbourhood
of $p\in Y$ contains its intersection with $Y$. Moreover $Y$ embeds in
$X$ by taking a representative of each of its points, so it is locally
countable.

Being locally compact and Hausdorff, $Y$ is completely regular.
Thus $Y$ is [zero-dimensional](locally-countable-completely-regular-implies-zero-dimensional.md).
Two distinct points would be separated by a clopen set, contrary to
connectedness. Hence any two points of $Q$ specialise to the same closed
point. This gives [ultraconnectedness in $X$](kolmogorov-quotient-ultraconnected.md). $\blacksquare$
