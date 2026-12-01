---
name: Plane with rational pairs removed
aliases: [irrational-coordinate plane]
cross_ids:
  steen-seebach: [33]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IrrationalCoordinatePlane
  module: TopologyByExample.Spaces.IrrationalCoordinateProperties
references:
  - {source: steen-seebach-2e, locator: 'Example 33, item 2, pp. 62–63'}
forms:
  subject: the plane with rational pairs removed
---
## Definition

Give
$$X=\mathbb R^2\setminus\mathbb Q^2
  =\{(x,y):x\text{ is irrational or }y\text{ is irrational}\}$$
the subspace topology from the Euclidean plane.

## Description

This space is [arc connected](arc-connected.md) and
[locally arc connected](locally-arc-connected.md). It is
[second countable](second-countable.md),
[completely metrizable](completely-metrizable.md), and has
[cardinality continuum](cardinality-c.md).
Every [compact subset has empty interior](results/compact-interiors.md).
Consequently the space is [not weakly locally compact](weakly-locally-compact.md)
and, by the Baire category theorem, [not σ-compact](sigma-compact.md).
