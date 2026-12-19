---
name: Oscillating cylinder on the prism over the Higman order complex
construction: base
lean:
  type: TopologyByExample.HigmanCylinder.Space
  module: TopologyByExample.Spaces.HigmanCylinder
forms:
  subject: the prism over the Higman order complex with an oscillating cylinder attached
---
## Definition

Let $A$ be the [acyclic order complex with Higman fundamental group](../higman-order-complex/index.md).
Identify a vertex of $A\times[0,1]$ with the left base endpoint of an
[oscillating cylinder](../oscillating-cylinder/index.md). Give the result
the quotient topology.

## Description

Deform the cylinder vertically onto its base and contract that interval to
the attached endpoint. The prism then retracts by deformation to $A$.
The resulting space is [acyclic](acyclic.md) and
[not aspherical](aspherical.md). The attachment gives
[infinitely many homeomorphism orbits](finitely-many-orbits.md).
