---
name: The deleted ordinal square
aliases:
- The space Ω
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.DeletedOrdinalSquare
  module: TopologyByExample.Spaces.DeletedOrdinalProperties
references:
- source: gillman-jerison
  locator: Problem 8L, p. 128
forms:
  subject: the deleted ordinal square
---
## Definition

Let $W = [0, \omega_1]$ be the [closed ordinal space](../omega-one-plus-one/index.md)
with its order topology. The **deleted ordinal square** is
$$\Omega = (W \times W) \setminus \{(\omega_1, \omega_1)\},$$
with the subspace topology of the product. Its *top edge* is
$[0, \omega_1) \times \{\omega_1\}$, its *right edge* is
$\{\omega_1\} \times [0, \omega_1)$, and its *diagonal* is
$\{(\alpha, \alpha) : \alpha < \omega_1\}$.

## Description

The deleted ordinal square is [Hausdorff](t2.md), [ω-bounded](omega-bounded.md),
[sequentially compact](sequentially-compact.md), and
[weakly locally compact](weakly-locally-compact.md), but [not normal](normal.md).
It is [scattered](scattered.md) and [zero-dimensional](zero-dimensional.md),
[not first countable](first-countable.md), and does
[not satisfy the countable chain condition](countable-chain-condition.md).

Every continuous map to a metric space is
[constant on a deleted neighbourhood of the missing corner](results/tail-constancy.md).
The whole square $W \times W$ is its
[Stone–Čech compactification](results/stone-cech.md).
