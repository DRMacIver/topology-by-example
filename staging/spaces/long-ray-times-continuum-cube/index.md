---
name: Long ray times the continuum cube
cross_ids:
  pi-base: S000173
construction:
  operator: product
  args: [long-ray, continuum-cube]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LongRay × TopologyByExample.ContinuumCube"
  module: TopologyByExample.Spaces.ContinuumCubeProducts
forms:
  subject: the long-ray product with the continuum cube
references:
  - {source: pi-base, locator: S000173}
---
## Definition

The space is the product of [the long ray](../long-ray/index.md) and the
[continuum cube](../continuum-cube/index.md), with the product topology.

## Description

This product is [not normal](normal.md). It contains a closed copy of
$\omega_1\times[0,\omega_1]$, which is not normal.
