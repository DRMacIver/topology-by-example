---
status: lean
property: TopologyByExample.Pilot.property
seed: TopologyByExample.Pilot.Squares.seed
realise: TopologyByExample.Pilot.Squares.realise
initial:
  - alpha-1
  - baire
  - countable-dimensional
  - countable-pi-weight
  - finitely-generated-homology
  - ~has-countable-dispersion-set
  - locally-arc-connected
  - semilocally-contractible
  - strongly-paracompact
  - subparacompact
  - torsion-free-fundamental-group
  - trivial-first-homology
  - weight-at-most-c
  - arc-connected
  - fixed-point-property
  - has-cut-point
fixed: [1, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13, 15]
generators:
  - {changes: [2], lean: TopologyByExample.Pilot.Squares.tail}
  - {changes: [16], lean: TopologyByExample.Pilot.Squares.noCut}
  - {changes: [7, 14, 16], lean: TopologyByExample.Pilot.Squares.product}
---
