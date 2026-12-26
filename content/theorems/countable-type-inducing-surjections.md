---
name: Countable type under inducing surjections
kind: general
concerns:
  properties: [countable-type]
status: lean
lean: TopologyByExample.CountableTypeSpace.induced_iff
---
## Statement

Suppose $f\colon X\to Y$ is onto and the open sets of $X$ are precisely
the preimages of open sets of $Y$. Then $X$ is [of countable type](../properties/countable-type.md) if and only if $Y$ is.

## Proof

The map is continuous, open and closed, since surjectivity gives
$f[f^{-1}(A)]=A$ and the description using preimages holds for
closed sets as well. The fibres are indiscrete, hence compact.
Thus the [proper map theorem](countable-type-proper-preimages.md)
gives the implication from $Y$ to $X$. Preimages of compact sets
are compact by the same argument, so every compact set in $Y$ is the image
of a compact set in $X$.
The [open map theorem](countable-type-open-images.md) gives the reverse implication. $\blacksquare$
