---
name: Principal pairs over the Stone–Čech compactification
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.StoneCechPairs.Space
  module: TopologyByExample.Spaces.StoneCechPairs
forms:
  subject: the space of principal pairs over the Stone–Čech compactification
---
## Definition

Let $Q=\beta\mathbb N$ be the
[Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md),
viewed as the space of ultrafilters on $\mathbb N$. Write $p_n$ for the
principal ultrafilter at $n$. Adjoin a distinct point $b_n$ for each
$n\in\mathbb N$ to obtain a space $X$. Declare $U\subseteq X$ open if
$U\cap Q$ is open in $Q$ and $b_n\in U$ implies $p_n\in U$ for every $n$.
Both conditions are preserved by arbitrary unions and finite intersections.

Thus $Q$ is an open subspace with its original topology. As $\{p_n\}$
is open in $Q$, the pair $D_n=\{b_n,p_n\}$ is the least open neighbourhood
of $b_n$. Let $r:X\to Q$ fix $Q$ and send $b_n$ to $p_n$.

## Description

This [extremally disconnected](extremally-disconnected.md) space is
[metacompact](metacompact.md) and [subparacompact](subparacompact.md)
but [not countably paracompact](countably-paracompact.md). The obstruction
comes from the cover by $Q$ and the pairs $D_n$. Every open refinement
must retain every pair, and all of them meet the compact subspace $Q$.

The space is [sober](sober.md) and [coherent](coherent.md) and has a
[basis of compact open sets](compact-open-basis.md). Its
[components are not all open](open-components.md).
