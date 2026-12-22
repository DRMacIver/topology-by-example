---
name: Uniqueness of a closed point in the presence of a generic point
kind: general
concerns:
  properties: [artinian, has-generic-point, has-closed-point, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.unique_closed
---
## Statement

An [Artinian](../properties/artinian.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space with a generic point and a closed point has exactly one
closed point.

## Proof

Two distinct closed points would form a closed discrete pair.
Every neighbourhood of either would contain the
[generic point](../properties/has-generic-point.md), precluding
disjoint neighbourhoods. $\blacksquare$
