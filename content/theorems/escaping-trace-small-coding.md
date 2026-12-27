---
name: 'Traces of a dense sequence below the splitting number'
kind: general
concerns:
  properties: [separable]
status: lean
lean: TopologyByExample.EscapingTraces.code_small
references:
  - source: bardyla-nyikos-zdomskyy-2025
    locator: 'Propositions 4.10 and 4.11, pp. 9–10'
    note: 'The refinement argument there uses both the splitting and bounding numbers. With integer singletons only the splitting bound is needed here.'
---
## Statement

Suppose $X$ is nonempty and [separable](../properties/separable.md)
and $\mathcal B$ is a base of size less than the
[splitting number](bounding-dominating-splitting-numbers.md)
$\mathfrak s$. There is a [trace extension with escaping ultrafilters](../families/escaping-trace-extensions/index.md)
using this base.

## Proof

Take a dense sequence $u:\mathbb N\to X$ repeating each of its
values infinitely often. Set $A_B=u^{-1}(B)$. The trace of any
nonempty basic open is infinite. Disjointness and finite covers
are respected exactly by inverse images.

Call an infinite $F\subseteq\mathbb N$ *eligible* if some ultrafilter
$p$ on $X$ satisfies, for each $B\in\mathcal B$ and all sufficiently
large $n\in F$, the equivalence $n\in A_B\iff B\in p$.
Every infinite $S\subseteq\mathbb N$ contains an eligible set.
Indeed, let $f$ enumerate $S$ increasingly.
The family $\{f^{-1}(A_B):B\in\mathcal B\}$ has size less than
$\mathfrak s$. Hence there is an infinite $H\subseteq\mathbb N$
which no member splits, meaning that each member either contains
almost all of $H$ or misses almost all of it. Put $F=f[H]$.
The image under $u$ of a free ultrafilter containing $F$ gives
the required $p$.

Choose a maximal almost disjoint family of eligible sets, using
Zorn's lemma since a chain has its union as an upper bound.
If some infinite $S$ had finite intersection with every member,
an eligible subset of $S$ could be adjoined. Thus this family and
its witnessing ultrafilters give the remaining data. $\blacksquare$
