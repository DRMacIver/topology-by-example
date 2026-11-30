---
name: Nested interval topology
aliases: [nested interval space]
cross_ids:
  steen-seebach: [52]
  pi-base: S000044
construction:
  operator: product
  args: [right-order-reverse-naturals, indiscrete-pair]
lean:
  type: Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤
  module: TopologyByExample.Spaces.NestedInterval
references:
  - {source: steen-seebach-2e, locator: "Example 52, pp. 76–77", note: "on the interval $(0, 1)$, with the open sets $\\emptyset$, $(0, 1)$ and $(0, 1 - 1/n)$ for $n \\ge 2$"}
forms:
  subject: the nested interval topology
---
## Definition

Let $N$ be the natural numbers with the
[right order topology for the reverse order](../right-order-reverse-naturals/index.md): its
nonempty open sets are $\mathbb{N}$ and the initial segments $\{0, 1, \dots, n\}$. Let $Y$ be an
[indiscrete space with at least two points](../indiscrete-pair/index.md), for instance
$\{0, 1\}$. The **nested interval topology** is the product $N \times Y$: its nonempty open sets
are the whole space and the sets $\{0, 1, \dots, n\} \times Y$, an increasing sequence of nested
open sets. Everything below holds for every such $Y$.

The topology is classically described on the interval $(0, 1)$: its open sets are $\emptyset$,
$(0, 1)$ and the intervals $U_n = (0, 1 - 1/n)$ for $n \ge 2$. The intervals $[1 - 1/n, 1 - 1/(n + 1))$ for
$n \ge 2$, together with $(0, 1/2)$, cut $(0, 1)$ into countably many blocks, each with the
cardinality of the continuum, and $U_{n+2}$ is the union of the first $n + 1$ of them. So the
classical space is $N \times Y$ with $Y$ the interval $(0, 1)$ with the indiscrete topology:
[the two spaces are homeomorphic](results/interval-description.md).

## Description

The open sets form a chain, and every nonempty open set contains the first block
$\{0\} \times Y$, so the space is [hyperconnected](../../theorems/product-hyperconnected.md),
[path connected](../../theorems/product-path-connected.md) and
[locally path connected](../../theorems/product-locally-path-connected.md). Dually, the nonempty
closed sets are the whole space and the complements $\{n + 1, n + 2, \dots\} \times Y$ of the
open sets, so any two of them meet: the space is
[ultraconnected](../../theorems/product-ultraconnected.md), and so normal, and even
[completely normal](../../theorems/product-indiscrete-completely-normal.md). It is
[not T₀](../../theorems/product-t0.md) and [not regular](../../theorems/product-regular.md).

The space has only countably many open sets, so it is
[second countable](../../theorems/product-second-countable.md). The open sets
$\{0, \dots, n\} \times Y$ cover it with no finite subcover, so it is not compact; it is even
[not countably paracompact](../../theorems/product-indiscrete-countably-paracompact.md). Yet each of
these open sets is compact, since an open set meeting its last block $\{n\} \times Y$ contains
it entirely, so the space is
[weakly locally compact](../../theorems/product-weakly-locally-compact.md), and every nonempty set
has an accumulation point, so it is
[limit point compact](../../theorems/product-indiscrete-limit-point-compact.md).
