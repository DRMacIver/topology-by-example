---
name: Normality from a locally finite closed cover
kind: general
status: lean
lean: TopologyByExample.normalSpace_of_locallyFinite_closed_cover
---
## Statement

If a space has a locally finite closed cover whose members are normal as
subspaces, then the space is normal.

## Proof

Take the disjoint sum of the cover members and map it onto the space by their
inclusions. The sum is normal, and this map is continuous and surjective.

A closed subset of the sum has a closed trace on each summand. Its image
in each cover member is closed in the ambient space. These images form a
locally finite family, so their union is closed. Thus the map is closed.

Disjoint closed sets in the target have disjoint closed inverse images.
Separate those inverse images by disjoint open sets $U$ and $V$ in the sum.
The complements of the images of $U^c$ and $V^c$ are disjoint open
neighbourhoods of the original closed sets. $\blacksquare$
