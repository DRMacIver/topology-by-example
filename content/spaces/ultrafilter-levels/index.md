---
name: Tower of free ultrafilters
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterLevels.Space
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle09
forms:
  subject: the tower of free ultrafilters
---
## Definition

Start with the set $L_0=[0,5]$. For each $n$, let $L_{n+1}$ be the set
of all free ultrafilters on $L_n$. Take the disjoint union of the sets
$L_n$ for $n\in\mathbb N$. A subset $U$ is open precisely when
$$
p\in U\cap L_{n+1}\quad\Longrightarrow\quad U\cap L_n\in p
$$
for all $n$ and $p$. In particular every subset of $L_0$ is open.

## Description

Each new level supplies limits for the free ultrafilters on the preceding
one. Thus [each level is relatively compact](sigma-relatively-compact.md).
At the same time [all compact sets are finite](anticompact.md).
The key is that maps from a level into the usual real interval extend
continuously over the levels above it by taking ultrafilter limits.

This [T₁ space](t1.md) separates
[Markov $k$-Menger from $k$-Rothberger](results/separation.md).
Its [relatively compact subsets](results/bounded.md) have a countable
cofinal family, whereas its compact subsets do not.
