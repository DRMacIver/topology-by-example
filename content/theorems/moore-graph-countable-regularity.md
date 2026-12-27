---
name: 'Testing regularity on countable subspaces'
kind: general
concerns:
  properties: [regular, first-countable]
status: lean
lean: TopologyByExample.MooreGraphs.regular_of_countable
---
## Statement

A first countable space is regular if all of its countable
subspaces are regular.

## Proof

Suppose regularity fails at $x$. There is a neighbourhood
$W$ of $x$ such that for a decreasing open local basis
$(U_n)$ at $x$ we can take
$y_n\in\overline{U_n}\setminus W$ for each $n$.
By [first countability](first-countable-implies-frechet-urysohn.md)
choose a sequence in $U_n$ converging to $y_n$.

The subspace consisting of $x$, all $y_n$ and all the terms
of the sequences is countable. In it the closure of the trace
of $U_n$ contains $y_n$ for each $n$, so no closed
neighbourhood of $x$ lies inside the trace of $W$.
This contradicts regularity of the subspace. $\blacksquare$
