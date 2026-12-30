---
name: 'Nowhere local compactness passes to proper images and to domains of open maps'
kind: general
concerns:
  properties: [nowhere-locally-compact, compact]
status: lean
lean: TopologyByExample.CofiniteTorus.nowhere_transfer

---
## Statement

Let $q:X\to Y$ be continuous.

* If $q$ is a closed surjection with [compact](../properties/compact.md)
  fibres and $X$ is
  [nowhere locally compact](../properties/nowhere-locally-compact.md),
  then so is $Y$.
* If $q$ is open and $Y$ is nowhere locally compact, then so is $X$.

## Proof

The first map pulls compact sets back to compact sets. Indeed,
cover a fibre by finitely many members of an open cover and use
closedness to do so over a neighbourhood of its image point. A compact
subset of $Y$ needs only finitely many such neighbourhoods. A
compact set with nonempty interior would therefore pull back to
one with nonempty interior.

For the second assertion the image of a compact set with
nonempty interior is compact and contains a nonempty open set. $\blacksquare$
