---
name: Countable nested interval model
aliases: []
construction:
  operator: product
  args: [right-order-reverse-naturals, indiscrete-pair]
lean:
  type: Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤
  module: TopologyByExample.Spaces.NestedIntervalContinuum
references:
  - {source: steen-seebach-2e, locator: "Example 52, pp. 76–77", note: "on the interval $(0, 1)$, with the open sets $\\emptyset$, $(0, 1)$ and $(0, 1 - 1/n)$ for $n \\ge 2$"}
forms:
  subject: the countable nested interval model
---
## Definition

Let $N$ be the natural numbers with the
[right order topology for the reverse order](../right-order-reverse-naturals/index.md): its
nonempty open sets are $\mathbb{N}$ and the initial segments $\{0, 1, \dots, n\}$ for $n \in \mathbb{N}$. Let $Y = \{0, 1\}$ carry the
[indiscrete topology](../indiscrete-pair/index.md). The **countable nested interval model** is the product $N \times Y$: its nonempty open sets
are the whole space and the sets $\{0, 1, \dots, n\} \times Y$, an increasing sequence of nested
open sets.

The [classical nested interval topology](../nested-interval-continuum/index.md) is defined on the interval $(0, 1)$ by taking the open sets to be $\emptyset$,
$(0, 1)$ and the intervals $U_n = (0, 1 - 1/n)$ for $n \ge 2$. The intervals $[1 - 1/n, 1 - 1/(n + 1))$ for
$n \ge 2$, together with $(0, 1/2)$, partition $(0, 1)$ into countably many blocks, each of
cardinality $\mathfrak{c}$, and $U_{n+2}$ is the union of the first $n + 1$ of them. Thus the
classical space is [homeomorphic](results/interval-description.md) to $N \times Z$, where $Z$ is the interval $(0, 1)$ with the indiscrete topology; the countable model replaces this continuum-sized indiscrete factor by the two-point indiscrete space $Y$.

## Description

The space is [countable](countable.md). Its open sets form a chain, and every nonempty open set contains the first block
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
