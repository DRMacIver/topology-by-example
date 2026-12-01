---
name: Nested interval topology on $(0,1)$
aliases:
- classical nested interval topology
cross_ids:
  steen-seebach:
  - 52
  pi-base: S000044
construction:
  operator: product
  args:
  - right-order-reverse-naturals
  - indiscrete-reals
lean:
  type: TopologyByExample.NestedIntervalContinuum.Space
  module: TopologyByExample.Spaces.NestedIntervalContinuum
references:
- source: steen-seebach-2e
  locator: Example 52, pp. 76–77
  note: nested interval topology
forms:
  subject: the nested interval topology on $(0,1)$
---
## Definition

Let $N$ be the natural numbers in reverse order, with their [right order topology](../right-order-reverse-naturals/index.md), and let $Y$ be the [indiscrete real line](../indiscrete-reals/index.md). The space is $N \times Y$ with the product topology.

It is [homeomorphic](results/interval-description.md) to $(0,1)$ with the topology whose open sets are the empty set, the whole interval, and $(0,1-1/n)$ for integers $n\ge 2$.

## Description

The factor $Y$ has [cardinality $\mathfrak{c}$](../indiscrete-reals/cardinality-c.md), and the product also has [cardinality $\mathfrak{c}$](../../theorems/product-cardinality-c-right-smaller-other.md). The [countable product model](../nested-interval/index.md) instead uses a two-point indiscrete factor.
