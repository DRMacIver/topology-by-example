---
name: "Strong parallel line topology"
aliases: []
cross_ids:
  steen-seebach: [96]
  pi-base: S000094
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.StrongParallelLine"
  module: TopologyByExample.Spaces.RealAndMetric.Bundle07
---
## Definition

Let $D$ be the [double arrow space](../double-arrow/index.md): the set
$$\big((0, 1] \times \{0\}\big) \cup \big([0, 1) \times \{1\}\big)$$
with the lexicographic order, $(x, i) < (y, j)$ iff $x < y$, or $x = y$ and $i < j$, and its
order topology. Call $A = (0, 1] \times \{0\}$ the *lower line* and $B = [0, 1) \times \{1\}$ the
*upper line*. The **strong parallel line topology** $X$ is the same set with the topology generated
by the open sets of $D$ together with the set $B$. Write $\pi(x, i) = x$ for the first
coordinate.

The sets
$$[a, b) \times \{1\} \quad\text{and}\quad \big((a, b] \times \{0\}\big) \cup \big((a, b) \times \{1\}\big), \qquad 0 \le a < b \le 1,$$
form a [base](results/base.md): half-open intervals on the upper line, and half-open intervals on
the lower line together with the open interval above them.

## Description

The topology of $X$ is [finer than that of $D$, with the upper line open and dense](results/finer-than-double-arrow.md).
It is [totally separated](totally-separated.md), [first countable](first-countable.md),
[separable](separable.md) and [hereditarily Lindelöf](hereditarily-lindelof.md), but
[not second countable](second-countable.md). It is [not σ-compact](sigma-compact.md), since
[compact subsets of the lower line are countable](results/compact-subsets-of-lower-line.md), and
[not semiregular](semiregular.md). Every continuous real function on it is bounded: it is
[pseudocompact](pseudocompact.md). It is a [Baire space](baire.md) and
[has no isolated point](has-isolated-point.md).
