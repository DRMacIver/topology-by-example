---
name: Pseudoradial extension of $\beta\mathbb N$ by discrete layers
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RadialLayers.Space
  module: TopologyByExample.Spaces.RadialLayers
forms:
  subject: the pseudoradial extension by discrete layers
---
## Definition

Let $Y$ be the [Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md).
Adjoin to $Y$ all triples $(i,d,\mathcal F)$ with $i,d\in\mathbb N$ and
$\mathcal F\subseteq\mathcal P(Y)$. Write $\mathcal N_y$ for the family
of all open neighbourhoods of $y$ in $Y$.

A subset $U$ of the resulting set $X$ is open if it satisfies all three
conditions below.

1. If $y\in U\cap Y$, then $(i,0,\mathcal N_y)\in U$ for all sufficiently large $i$.
2. If $(i,d,\mathcal F)\in U$ and $\mathcal F$ is finite, then
   $\bigcap\mathcal F\subseteq U$, with $\bigcap\varnothing=Y$.
3. If $(i,d,\mathcal F)\in U$ and $\mathcal F$ is infinite, order the
   family $\mathcal F$ in the least ordinal of its cardinality. For every
   such well-ordering we require
   $(i,d+1,\mathcal F_{\leq A})\in U$ for all sufficiently large
   $A\in\mathcal F$. Here $\mathcal F_{\leq A}$ is the initial segment
   ending at $A$, including $A$ itself.

These conditions hold for $X$ and pass to arbitrary unions.
They pass to finite intersections because the intersection of two
tails of a well-order is again a tail.

## Description

The [original subspace retains its topology](contains-beta-nat.md).
The three conditions make $X$ [pseudoradial](pseudoradial.md).
The index $i$ allows a neighbourhood of $Y$ to omit any one copy of
the construction. This makes each layer with $i$ and $d$ fixed discrete,
so $X$ is [countable-dimensional](countable-dimensional.md). It is also
[$T_0$](t0.md) and [quasi-sober](quasi-sober.md).
