---
name: Square of the sine continuum network
construction:
  operator: product
  args: [sine-continuum-network, sine-continuum-network]
lean:
  type: TopologyByExample.SineContinuumNetwork.Space × TopologyByExample.SineContinuumNetwork.Space
  module: TopologyByExample.Spaces.SineContinuumNetwork
forms:
  subject: the square of the sine continuum network
---
## Definition

Let $X$ be the [sine continuum network](../sine-continuum-network/index.md).
Give $X^2$ the [product topology](../../operators/product.md).

## Description

The square is [connected](../../theorems/product-connected.md),
[locally connected](../../theorems/product-locally-connected.md),
[metrizable](../../theorems/product-metrizable.md) and
[$\sigma$-compact](../../theorems/product-sigma-compact.md).
Every path in it is [constant](../../theorems/product-totally-path-disconnected.md)
since both coordinate paths are constant.

Although $X$ has a [countable dispersion set](../sine-continuum-network/has-countable-dispersion-set.md),
$X^2$ [has none](../../theorems/product-not-has-countable-dispersion-set-left.md).
Indeed $X$ contains a copy of the iterated radial sine continuum, which
maps onto the unit interval. Hence $X$ is uncountable. Any countable
subset of $X^2$ misses a whole connected copy $\{x\}\times X$ of $X$.
