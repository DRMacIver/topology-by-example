---
name: Productive Lindelöfness under proper maps
kind: general
concerns: {properties: [productively-lindelof]}
status: lean
lean: TopologyByExample.ProductivelyLindelof.preimage
---
## Statement

If $f:X\to Y$ is continuous and closed with compact fibres and
$Y$ is [productively Lindelöf](../properties/productively-lindelof.md), then $X$ is productively Lindelöf. In particular this condition passes to closed subspaces.

## Proof

For any Lindelöf space $Z$ the map
$f\times\operatorname{id}_Z:X\times Z\to Y\times Z$ is proper.
Its target is Lindelöf, so its domain is
[Lindelöf](lindelof-proper-preimages.md).

Here we use that products of proper maps are proper. Indeed, an ultrafilter
whose image converges to a point has each coordinate converging to some
point of the corresponding fibre, by closedness and compactness of that
fibre. Thus the ultrafilter converges to the tuple of these points.
For a closed subspace use the inclusion map. $\blacksquare$
