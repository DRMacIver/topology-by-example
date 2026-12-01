---
name: The Stone–Čech remainder of the natural numbers
aliases:
- ℕ*
- N*
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.StoneCechRemainder
  module: TopologyByExample.Spaces.StoneCechRemainder
references:
- source: gillman-jerison
  locator: Problems 6R.1 and 6S, pp. 98–99
forms:
  subject: the Stone–Čech remainder of the natural numbers
---
## Definition

Let $\beta\mathbb N$ be the [space of ultrafilters on the natural numbers](../stone-cech-naturals/index.md). Its **remainder** $\mathbb N^*$ is the subspace of nonprincipal ultrafilters, obtained by deleting the principal ultrafilter at each natural number. For $A\subseteq\mathbb N$, write $A^*=\{u\in\mathbb N^*:A\in u\}$.

## Description

The remainder is [compact](compact.md), [Hausdorff](t2.md) and [zero-dimensional](zero-dimensional.md). Its [clopen subsets](results/clopen-subsets.md) are exactly the sets $A^*$. Their [inclusion relation](results/clopen-inclusion.md) records inclusion of subsets of the naturals modulo finite sets.

It is [not extremally disconnected](extremally-disconnected.md) and [not sequentially compact](sequentially-compact.md). It contains a [closed copy of $\beta\mathbb N$](results/compactification-copy.md), and has [cardinality $2^{\mathfrak c}$](results/cardinality.md).
