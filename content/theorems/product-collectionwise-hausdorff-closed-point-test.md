---
name: A test for collectionwise Hausdorffness of a product using closed points
kind: general
concerns: {properties: [collectionwise-hausdorff, has-closed-point]}
status: lean
lean: TopologyByExample.ProductSeparation.collectionwise_iff
---
## Statement

Suppose $X$ fails to be
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
Then $X\times Y$ is collectionwise Hausdorff if and only if $Y$
has no [closed point](../properties/has-closed-point.md).

## Proof

The [closed copy of $X$](product-collectionwise-hausdorff-closed-point.md)
rules out a closed point in $Y$ when the product is collectionwise
Hausdorff. Conversely, a closed singleton of the product would have
a closed singleton as a vertical section. If $Y$ has no closed point,
therefore, neither does the product. It can have no nonempty closed
discrete subset, since each singleton in such a subset would be closed.
