---
name: Lindelöfness of the square under proper maps
kind: general
concerns: {properties: [lindelof-square]}
status: lean
lean: TopologyByExample.LindelofSquare.preimage
---
## Statement

If $f:X\to Y$ is continuous and closed with compact fibres and
$Y$ has a [Lindelöf square](../properties/lindelof-square.md), then $X$ has a Lindelöf square. In particular this condition passes to closed subspaces.

## Proof

The map $f\times f:X^2\to Y^2$ is proper. Its target is Lindelöf,
so its domain is [Lindelöf](lindelof-proper-preimages.md).

Here we use that products of proper maps are proper. Indeed, an ultrafilter
whose image converges to a point has each coordinate converging to some
point of the corresponding fibre, by closedness and compactness of that
fibre. Thus the ultrafilter converges to the tuple of these points.
For a closed subspace use the inclusion map. $\blacksquare$
