---
status: lean
property: TopologyByExample.Pilot.property
seed: TopologyByExample.Pilot.Corners.seed
realise: TopologyByExample.Pilot.Corners.realise
initial:
  - alpha-1
  - ~baire
  - countable-dimensional
  - countable-pi-weight
  - finitely-generated-homology
  - ~has-countable-dispersion-set
  - ~locally-arc-connected
  - ~semilocally-contractible
  - strongly-paracompact
  - ~subparacompact
  - torsion-free-fundamental-group
  - trivial-first-homology
  - weight-at-most-c
  - ~arc-connected
  - fixed-point-property
  - ~has-cut-point
fixed: [1, 3, 4, 5, 6, 8, 9, 11, 12, 13, 15]
generators:
  - {changes: [2], lean: TopologyByExample.Pilot.Corners.baire}
  - {changes: [10], lean: TopologyByExample.Pilot.Corners.subpara}
  - {changes: [7, 16], lean: TopologyByExample.Pilot.Corners.localCut}
  - {changes: [7, 14, 16], lean: TopologyByExample.Pilot.Corners.arcsCut}
  - {changes: [2, 7, 10], lean: TopologyByExample.Pilot.Corners.restricted}
  - {changes: [2, 7, 14], lean: TopologyByExample.Pilot.Corners.double}
---
