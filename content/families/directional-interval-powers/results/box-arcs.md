---
name: 'Arc connectedness of products of blocks'
status: lean
lean: TopologyByExample.DirectionalInterval.arcConnected_of_box
order: 9
---
## Statement

Every space homeomorphic to a product of at least two blocks is
arc connected.

## Proof

Take two distinct points in the product and a coordinate in
which they differ. If there are at least three coordinates, use
[two other coordinates](three-coordinates.md) for the planar projection.
In a square use [the two coordinates together](two-coordinates.md).
In either case the resulting path is an embedding whose image lies
in the product, and a homeomorphism carries it to an arc in the
given space. $\blacksquare$
