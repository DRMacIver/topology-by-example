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

Let $N$ be the natural numbers with the [right order topology for the reverse order](../right-order-reverse-naturals/index.md): its nonempty open sets are $\mathbb{N}$ and the initial segments $\{0, 1, \dots, n\}$ for $n \in \mathbb{N}$. Let $Y$ be the [indiscrete real line](../indiscrete-reals/index.md). The **nested interval topology on $(0, 1)$** is realised as the product $N \times Y$ with the product topology; its nonempty open sets are the whole space and the nested sets $\{0, 1, \dots, n\} \times \mathbb{R}$, every one of which contains the block $\{0\} \times \mathbb{R}$.

Equivalently, this product is [homeomorphic](results/interval-description.md) to the open interval $(0, 1)$ with the topology whose open sets are $\emptyset$, $(0, 1)$, and $(0, 1 - 1/n)$ for integers $n \ge 2$.

## Description

Because $Y$ has [cardinality $\mathfrak{c}$](../indiscrete-reals/cardinality-c.md), the space is [uncountable](countable.md) of [cardinality $\mathfrak{c}$](../../theorems/product-cardinality-c-right-smaller-other.md) (whereas the [countable nested interval model](../nested-interval/index.md) uses a two-point indiscrete factor). Having continuum-sized blocks makes it [injectively path connected](injectively-path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md). It is also [hyperconnected](../../theorems/product-hyperconnected.md), [ultraconnected](../../theorems/product-ultraconnected.md), [completely normal](../../theorems/product-indiscrete-completely-normal.md), [weakly locally compact](../../theorems/product-weakly-locally-compact.md) and [limit point compact](../../theorems/product-indiscrete-limit-point-compact.md), while being [not T₀](../../theorems/product-t0.md), [not regular](../../theorems/product-regular.md) and [not countably paracompact](../../theorems/product-indiscrete-countably-paracompact.md).
