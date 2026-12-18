---
name: "Weak contractibility in the absence of circles"
kind: general
concerns: {properties: [path-connected, t2, weakly-contractible], spaces: [circle]}
status: lean
lean: TopologyByExample.PolishSpaces.weakContractible_of_no_circle
---
## Statement

A nonempty path connected Hausdorff space containing no simple closed
curve is [weakly contractible](../properties/weakly-contractible.md).

## Proof

For a map from a sphere of positive dimension the image is compact and
connected. The map onto its image is closed and hence quotient. The
image is second countable since finite unions of basic opens covering
a fibre give open neighbourhoods by taking complements of the images
of their complements. It is therefore metrizable. Components of open
sets in the image have open preimages, since those preimages are
unions of components of open sets in the sphere. Thus the image is
locally connected and, by complete metrizability, locally path connected.
It contains no circle, so it [contracts](no-circle-contraction.md).
This contracts the original map. A map from the zero-sphere contracts
by joining its two values by a path. $\blacksquare$
