---
name: Ultrafilter chain
construction: base
lean:
  type: TopologyByExample.UltrafilterChain
  module: TopologyByExample.Spaces.UltrafilterChain
forms:
  subject: the ultrafilter chain
---
## Definition

Let $\mathfrak c=2^{\aleph_0}$, viewed as an initial ordinal. Choose free
ultrafilters $(F_\alpha)_{\alpha<\mathfrak c}$ on $\mathbb N$ so that
every infinite subset of $\mathbb N$ belongs to at least one of them.
For example, enumerate the subsets of $\mathbb N$ and, for each infinite
one, extend it together with the cofinite filter to an ultrafilter. At
the remaining indices use any free ultrafilter.

Adjoin to the isolated natural numbers a point $p_\alpha$ for each
$\alpha<\mathfrak c$. A set $U$ is open if, whenever $p_\alpha\in U$,
for every $\beta\le\alpha$ we have both $p_\beta\in U$ and
$U\cap\mathbb N\in F_\beta$.

## Description

The points $p_\alpha$ form a chain under specialization. This makes the
space [completely normal](completely-normal.md) but [not T₁](t1.md).
In any countable open cover some member contains the entire chain and
misses only finitely many natural numbers. Thus the space is
[countably compact](countably-compact.md). The natural numbers in their
usual order have [no convergent subsequence](sequentially-compact.md).
