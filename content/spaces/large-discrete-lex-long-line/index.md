---
name: Large discrete set lexicographically times the long line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LargeDiscreteLexLongLine.Space
  module: TopologyByExample.Spaces.FrontierSpaces4
forms:
  subject: the lexicographic product of a discrete set of size $2^{\mathfrak{c}}$ with the long line
---
## Definition

Let $Y$ be the initial ordinal of cardinality $2^{\mathfrak{c}}$, equipped with its well-order and the discrete topology, and let $L$ be the two-sided [long line](../long-line/index.md). Take $X = Y \times L$ with the product topology and the lexicographic linear order defined by $(y_1, t_1) < (y_2, t_2)$ if $y_1 < y_2$, or if $y_1 = y_2$ and $t_1 < t_2$.

## Description

This space is [linearly orderable](linearly-orderable.md) and [bihomogeneous](bihomogeneous.md), but is [not para-Lindelöf](para-lindelof.md) and does not have [weight at most $\mathfrak{c}$](weight-at-most-c.md).