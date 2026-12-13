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
