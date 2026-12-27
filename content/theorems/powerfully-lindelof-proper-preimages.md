---
name: Powerful Lindelöfness under proper maps
kind: general
concerns: {properties: [powerfully-lindelof]}
status: lean
lean: TopologyByExample.PowerfullyLindelof.preimage
---
## Statement

If $f:X\to Y$ is continuous and closed with compact fibres and
$Y$ is [powerfully Lindelöf](../properties/powerfully-lindelof.md), then $X$ is powerfully Lindelöf. In particular this condition passes to closed subspaces.

## Proof

Apply $f$ coordinatewise to obtain a proper map
$X^{\mathbb N}\to Y^{\mathbb N}$. Its target is Lindelöf, so its
domain is [Lindelöf](lindelof-proper-preimages.md).

Here we use that products of proper maps are proper. Indeed, an ultrafilter
whose image converges to a point has each coordinate converging to some
point of the corresponding fibre, by closedness and compactness of that
fibre. Thus the ultrafilter converges to the tuple of these points.
For a closed subspace use the inclusion map. $\blacksquare$
