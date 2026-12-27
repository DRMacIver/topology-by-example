---
name: Countable covers by images of Alster spaces
kind: general
concerns: {properties: [alster]}
status: lean
lean: TopologyByExample.Alster.of_images
---
## Statement

A space covered by countably many continuous images of [Alster](../properties/alster.md) spaces is Alster.
In particular a countable cover by Alster subspaces suffices.

## Proof

For each of the given maps, pull the family of $G_\delta$ sets back to
the source. Inverse images of $G_\delta$ sets are $G_\delta$, and every
compact set in the source has compact image, so it is covered by finitely
many members of the pullback family. Choose countably many members covering
that source. The corresponding original members cover the image. Collect
these choices over all the maps. For a cover by subspaces take inclusions. $\blacksquare$
