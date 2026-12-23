---
name: $W$-space
aliases: []
role: secondary
cross_ids:
  pi-base: P000187
lean: TopologyByExample.WSpace X
lean_invariant: TopologyByExample.WSpace.invariant
forms:
  adjective: a $W$-space
  predicate: is a $W$-space
  negation: is not a $W$-space
  plural: are $W$-spaces
  plural_negation: are not $W$-spaces
---
## Definition

At a point $x$, the first player chooses a neighbourhood $U_n$ of $x$ in round $n$, and the second chooses $x_n\in U_n$. The first player wins if $x_n\to x$.

A **$W$-space** is a space in which the first player has a winning strategy at every point.

## Motivation

A $W$-space is defined by a game in which the first player tries to force the second player's points to converge to a given point by choosing smaller and smaller neighbourhoods. A countable neighbourhood base gives an immediate winning strategy, so every [first countable](../theorems/first-countable-implies-w-space.md) space is a $W$-space, and every $W$-space is [Fréchet–Urysohn](../theorems/w-space-implies-frechet-urysohn.md). For [locally countable](../theorems/w-space-locally-countable-implies-first-countable.md) spaces the property is equivalent to first countability. The [cofinite topology on the reals](../spaces/cofinite-reals/index.md) is a $W$-space that is not first countable.
