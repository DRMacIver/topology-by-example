---
name: Oscillating cylinder on the prism over the four-block complex
construction: base
lean:
  type: TopologyByExample.HigmanAsphericalCylinder.Space
  module: TopologyByExample.Spaces.HigmanAsphericalCylinder
forms:
  subject: the prism over the four-block complex with an oscillating cylinder attached
---
## Definition

Let $E$ be the [aspherical four-block complex with Higman fundamental group](../higman-four-block-complex/index.md).
Identify a vertex of $E\times[0,1]$ with the left base endpoint of an
[oscillating cylinder](../oscillating-cylinder/index.md). Give the result
the quotient topology.

## Description

Deform the cylinder vertically onto its base and contract that interval to
the attached endpoint. The prism then retracts by deformation to $E$.
The resulting space is [acyclic](acyclic.md) and
[aspherical](aspherical.md). The attachment gives
[infinitely many homeomorphism orbits](finitely-many-orbits.md).
