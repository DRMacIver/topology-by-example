---
name: Closed unit square
aliases: ['$[0, 1]^2$', closed 2-disk, '$D^2$']
construction:
  operator: product
  args: [unit-interval, unit-interval]
lean:
  type: "unitInterval × unitInterval"
  module: TopologyByExample.Spaces.CWComplexes.Bundle02
forms:
  subject: the closed unit square
---
## Definition

The **closed unit square** $[0, 1]^2$ is the product of two copies of the [unit interval](../unit-interval/index.md), with the product topology. It is homeomorphic to the closed $2$-disk $D^2$.

## Description

As a finite product of compact, contractible $1$-dimensional CW-complexes, the closed unit square is a [compact](../../properties/compact.md), [contractible](../../properties/contractible.md) [CW-complex](../../properties/cw-complex.md) of [covering dimension greater than one](dim-at-most-one.md). By Brouwer's fixed-point theorem it has the [fixed-point property](fixed-point-property.md) (and hence the [homeomorphism fixed-point property](../../properties/homeomorphism-fixed-point-property.md)). Its autohomeomorphism group has [finitely many orbits](finitely-many-orbits.md) — the boundary and the open interior — and because boundary points admit arbitrarily small contractible punctured neighbourhoods whereas interior points do not, the space is [not homogeneous](homogeneous.md).
