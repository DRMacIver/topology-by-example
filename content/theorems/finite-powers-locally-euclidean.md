---
name: Finite powers of locally Euclidean spaces
kind: general
concerns:
  properties: [locally-euclidean]
status: lean
lean: TopologyByExample.GroupPowerCharts.finitePower
---
## Statement

Every finite power of a [locally Euclidean](../properties/locally-euclidean.md)
space is locally Euclidean.

## Proof

At a tuple of points, pick a Euclidean chart at each coordinate.
The product chart has open domain and open image, since there are only
finitely many coordinates. Concatenating the lists of real coordinates
gives a single Euclidean model of dimension the sum of the chosen
dimensions. The empty product is a point, with dimension zero.
$\blacksquare$
