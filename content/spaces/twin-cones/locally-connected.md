---
value: true
status: lean
lean: TopologyByExample.TwinCone.locallyConnected
---
## Proof

A [closed surjection with connected fibres](../../theorems/closed-monotone-map-connected-preimages.md) pulls connected sets back
to connected sets. Indeed, a separation of the inverse image partitions
the fibres, and the two parts have relatively closed images since the
restriction over the given set is still closed. Apply this to the
projection $\pi$ from the [compact](compact.md) space $F$ onto the
disk. At unsplit points the inverse images of relative open disks
therefore give connected neighbourhoods.

At a split point over $p$ use instead the map
$(z,u)\mapsto(|z-p|,u(p))$ onto its image. This too is closed.
Its fibres at positive distance are whole fibres of $\pi$, and
at zero distance they are singletons. For $\epsilon>0$ sufficiently
small and any open arc $A$, the image contains
$[0,\epsilon)\times A$. Its inverse image is the corresponding
[sector](index.md), hence connected.

The cylinder on $F$ is now locally connected. So is its [quotient](../../theorems/compact-locally-connected-image.md)
$K$, and then the quotient $X$ of the disjoint union of two copies
of $K$. Indeed, the inverse image of any component of an open set
under a quotient map is a union of components of the open inverse
image, hence open when the domain is locally connected. $\blacksquare$
