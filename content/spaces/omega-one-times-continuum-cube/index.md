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

The space is the product $\omega_1 \times I^{\mathfrak{c}}$ of the
[first uncountable ordinal](../omega-one/index.md) $\omega_1$ and the
[continuum cube](../continuum-cube/index.md) $I^{\mathfrak{c}}$, with the
product topology.

## Description

The product $\omega_1 \times I^{\mathfrak{c}}$ is
[completely regular](../../theorems/product-completely-regular.md),
[Hausdorff](../../theorems/product-t2.md),
[weakly locally compact](../../theorems/product-weakly-locally-compact.md) and
[countably compact](countably-compact.md), yet
[not compact](../../theorems/product-compact.md) and
[not sequentially compact](sequentially-compact.md). It is also
[not normal](normal.md), because it contains a closed copy of
[$\omega_1 \times [0, \omega_1]$](../omega-one-times-successor/index.md), which
is [not normal](../omega-one-times-successor/normal.md).
