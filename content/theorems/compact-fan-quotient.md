---
name: 'The one-point compactification of a half-open cylinder as a quotient'
kind: general
concerns:
  properties: [compact, weakly-locally-compact, t2]
status: lean
lean: TopologyByExample.OstaszewskiFan.quotient_fold
---
## Statement

For any space $X$ write $X^*$ for its
[one-point compactification](../operators/one-point-compactification.md).
Call
$$
F(X)=\bigl(X\times(0,1]\bigr)^*
$$
the **compact fan** over $X$, with apex $a$ the added point.

Suppose $X$ is [Hausdorff](../properties/t2.md) with
[compact neighbourhoods](../properties/weakly-locally-compact.md).
Then the map
$$
q\colon X^*\times[0,1]\longrightarrow F(X)
$$
which fixes $X\times(0,1]$ and sends all other points to $a$ is a
quotient map.

## Proof

The cylinder $X\times(0,1]$ is open in $X^*\times[0,1]$. An open set
of the fan missing the apex therefore has open inverse image. An open
set containing the apex has compact complement in the cylinder. Its
inverse image is the complement of that same compact set in the
Hausdorff product, so is again open.

The product is [compact](tychonoff.md), and the fan is
[Hausdorff](one-point-compactification-t2.md) since the
[product cylinder has compact neighbourhoods](product-weakly-locally-compact.md).
The continuous surjection $q$ is therefore closed, hence quotient.
$\blacksquare$
