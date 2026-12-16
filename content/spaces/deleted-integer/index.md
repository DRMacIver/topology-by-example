---
name: Deleted integer topology
aliases: []
cross_ids:
  steen-seebach:
  - 7
  pi-base: S000006
construction:
  operator: product
  args:
  - discrete-naturals
  - indiscrete-reals
lean:
  type: TopologyByExample.DeletedIntegerContinuum.Space
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
references:
- source: steen-seebach-2e
  locator: Example 7
  note: the positive-interval presentation has the same countably infinite collection of indiscrete blocks
forms:
  subject: the deleted integer topology
---
## Definition

The **deleted integer topology** is the product of the [discrete natural numbers](../discrete-naturals/index.md)
and the [indiscrete real line](../indiscrete-reals/index.md).

Equivalently, it is [homeomorphic](results/deleted-integer-presentation.md) to
$\mathbb{R} \setminus \mathbb{Z}$ with the topology whose open sets are arbitrary unions of the
open intervals $(n, n + 1)$ for $n \in \mathbb{Z}$. Restricting this interval presentation to the
positive reals $(0, \infty) \setminus \mathbb{Z}$ gives a homeomorphic space, since a bijection
between $\mathbb{N}$ and $\mathbb{Z}$ reindexes the discrete family of open intervals
$(n, n + 1)$.

## Description

The space has [cardinality $\mathfrak{c}$](../../theorems/product-cardinality-c-right-smaller-other.md).
Each set $\{n\} \times \mathbb{R}$ is clopen and carries the indiscrete topology, and every open
set is a union of these sets. As a product of discrete $\mathbb{N}$ and indiscrete $\mathbb{R}$,
it is [second countable](../../theorems/product-second-countable.md),
[zero-dimensional](../../theorems/product-zero-dimensional.md),
[extremally disconnected](../../theorems/product-with-discrete-first-factor-extremally-disconnected.md),
[completely normal](../../theorems/product-with-discrete-first-factor-completely-normal.md),
[paracompact](../../theorems/product-paracompact-compact.md), and
[limit point compact](../../theorems/product-indiscrete-limit-point-compact.md), yet
[not T₀](../../theorems/product-t0.md), [not compact](../../theorems/product-compact.md), and
[not connected](../../theorems/product-connected.md).
