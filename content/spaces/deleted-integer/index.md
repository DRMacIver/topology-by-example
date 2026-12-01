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
  module: TopologyByExample.Spaces.DeletedIntegerContinuum
references:
- source: steen-seebach-2e
  locator: Example 7
  note: the positive-interval presentation has the same countably infinite collection of indiscrete blocks
forms:
  subject: the deleted integer topology
---
## Definition

The **deleted integer topology** is the product of the [discrete natural numbers](../discrete-naturals/index.md) and the [indiscrete real line](../indiscrete-reals/index.md).

It is [homeomorphic](results/deleted-integer-presentation.md) to $\mathbb{R}\setminus\mathbb{Z}$ with the topology whose open sets are unions of intervals $(n,n+1)$, for integers $n$.

Restricting the interval presentation to the positive real numbers gives a homeomorphic space: a bijection between the positive integers and the integers reindexes the discrete set of blocks.

## Description

Its underlying set has [cardinality $\mathfrak{c}$](../../theorems/product-cardinality-c-right-smaller-other.md). Each set $\{n\}\times\mathbb{R}$ is open and closed, and every open set is a union of these sets. Each of them carries the indiscrete topology.
