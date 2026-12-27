---
name: Countable unions of images of Lindelöf Σ-spaces
kind: general
concerns: {properties: [lindelof-sigma]}
status: lean
lean: TopologyByExample.LindelofSigma.of_images
---
## Statement

A space covered by countably many continuous images of [Lindelöf Σ-spaces](../properties/lindelof-sigma.md)
is a Lindelöf Σ-space.

## Proof

Take all images of compact sets belonging to the given covers and
all images of members of the corresponding countable families. These give
a compact cover and a countable family. An open set containing the image
of one of the compact sets pulls back to a neighbourhood of that set,
so the image of a suitable network member works. $\blacksquare$
