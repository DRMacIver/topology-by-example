---
name: Well-based $R_0$ spaces of countable $\pi$-character are first countable
kind: implication
hypotheses: [well-based, countable-pi-character, r0]
conclusion: first-countable
status: lean
lean: TopologyByExample.RadialMore.WellBased.firstCountable
cross_ids:
  pi-base: [T000909]
---
## Statement

Every [well-based](../properties/well-based.md) [$R_0$](../properties/r0.md)
space of [countable $\pi$-character](../properties/countable-pi-character.md)
is [first countable](../properties/first-countable.md).

## Proof

Suppose $x$ has no countable neighbourhood base. Then countable
intersections of neighbourhoods of $x$ are neighbourhoods, by the
[boundedness argument for well-ordered bases](well-based-implies-alpha-1.md).
Let $\mathcal B$ be a countable local $\pi$-base at $x$. Some $B\in\mathcal B$
lies in every neighbourhood of $x$. Otherwise for each $B$ we could choose
a neighbourhood failing to contain $B$, and their intersection would
be a neighbourhood containing no member of $\mathcal B$.

Choose $y\in B$. Every neighbourhood of $x$ contains $y$, so by $R_0$
every neighbourhood of $y$ contains $x$. In particular $x\in B$, making
the open set $B$ a least neighbourhood of $x$, a contradiction.
$\blacksquare$
