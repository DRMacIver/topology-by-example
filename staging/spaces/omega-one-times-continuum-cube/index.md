---
name: First uncountable ordinal times the continuum cube
cross_ids:
  steen-seebach: [106]
  pi-base: S000104
construction:
  operator: product
  args: [omega-one, continuum-cube]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube"
  module: TopologyByExample.Spaces.ContinuumCubeProducts
forms:
  subject: the ordinal product with the continuum cube
references:
  - {source: steen-seebach-2e, locator: 'Example 106, pp. 126–127'}
  - {source: pi-base, locator: S000104}
---
## Definition

The space is the product of [$\omega_1$](../omega-one/index.md) and the
[continuum cube](../continuum-cube/index.md), with the product topology.

## Description

This product is [not normal](normal.md). It contains a closed copy of
$\omega_1\times[0,\omega_1]$, which is not normal.
