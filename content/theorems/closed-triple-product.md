---
name: Three closed points in a product
kind: general
concerns: {properties: [has-closed-point, collectionwise-hausdorff]}
status: lean
lean: TopologyByExample.ClosedTriple.prod
---
## Statement

If $Y$ has a [closed point](../properties/has-closed-point.md) and
$X$ has a [closed triple](closed-triple-embedding.md), then
$Y\times X$ has a closed triple.

## Proof

For a closed point $y$ the inclusion $x\mapsto(y,x)$ has closed
image and is inverted there by the second projection. Apply
[preservation by a closed embedding](closed-triple-embedding.md).
$\blacksquare$
