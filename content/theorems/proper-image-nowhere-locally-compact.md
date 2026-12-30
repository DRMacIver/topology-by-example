---
name: 'Proper images and open maps for nowhere locally compact spaces'
kind: general
concerns:
  properties: [nowhere-locally-compact, compact]
status: lean
lean: TopologyByExample.CofiniteTorus.nowhere_image
---
## Statement

A continuous closed surjection with compact fibres takes a
[nowhere locally compact](../properties/nowhere-locally-compact.md)
space to another one. An open continuous map to a nowhere locally
compact space has nowhere locally compact domain.

## Proof

The first map pulls compact sets back to compact sets. Indeed,
cover a fibre by finitely many members of an open cover and use
closedness to do so over a neighbourhood of its label. A compact
set of labels needs only finitely many such neighbourhoods. A
compact set with nonempty interior would therefore pull back to
one with nonempty interior.

For the second assertion the image of a compact set with
nonempty interior is compact and contains a nonempty open set. $\blacksquare$
