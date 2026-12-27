---
name: An almost discrete space from a hitting ideal
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HittingFilter.Space required_pos_ch
  module: TopologyByExample.Theorems.HittingFilterSpace
forms:
  subject: the almost discrete space from a hitting ideal
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).
For a strictly increasing sequence $e:\mathbb N\to\mathbb N$ put
$$
C_n(e)=\{e(n^2+n+j):0\le j\le n\}.
$$
These are pairwise disjoint finite sets, since the last index
$n^2+2n$ is smaller than the first index $(n+1)^2+(n+1)$ of
the next block.

Let $\mathcal F$ be a [filter](../../glossary/filter-and-ultrafilter.md)
on $\mathbb N$ containing all cofinite sets. Call $A$ *positive* if it
meets every member of $\mathcal F$. Require the following two properties.

* For every sequence $(A_i)$ of positive sets, there is a strictly
  increasing $e$ with $e(i)\in A_i$ for all $i$ and
  $|C_n(e)\cap U|\to\infty$ for every $U\in\mathcal F$.
* For every sequence $(B_i)$ of infinite sets, some $U\in\mathcal F$
  satisfies $B_i\not\subseteq U$ for all $i$.

[Such a filter exists](results/filter.md). The complements of its members
form an ideal. The second condition says that one member of this ideal
hits every $B_i$.

On $\mathbb N$ isolate the positive integers and declare a set containing
$0$ open if it belongs to $\mathcal F$. The filter laws give closure
under finite intersections and arbitrary unions.

## Description

This [countable](countable.md) space has
[countable strong fan tightness](countable-strong-fan-tightness.md).
The [Reznichenko property](reznichenko.md) holds at the
[unique nonisolated point](almost-discrete.md), where the
[Pytkeev property fails](pytkeev.md). Every
[compact subspace is finite](anticompact.md).
