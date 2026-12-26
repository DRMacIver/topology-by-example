---
name: Hurewicz selection and a Lindelöf P-space factor
kind: transfer
operator: product
clauses:
  - [~arg1.hurewicz, ~arg2.p-space, ~arg2.lindelof, result.hurewicz]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.prod_pSpace
---
## Statement

Let $X$ have [the Hurewicz property](../properties/hurewicz.md) and let $Y$ be a
[Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md).
Then $X\times Y$ has the Hurewicz property. The same holds with the factors exchanged.

## Proof

Fix $y\in Y$. Given open covers $\mathcal U_n$ of $X\times Y$, take for
each $x\in X$ an open rectangle $V_{n,x}\times W_{n,x}$ containing $(x,y)$
and lying in a member of $\mathcal U_n$. Use
[indexed Hurewicz selection](hurewicz-indexed-selections.md) on the first sides.
The second sides of the selected rectangles form a countable family.
Their intersection $W_y$ is therefore an open neighbourhood of $y$.
For each $x$ the selections cover $\{x\}\times W_y$ in every sufficiently
late round.

Countably many $W_y$ cover $Y$. In round $n$ take the original cover members
corresponding to the selected rectangles for the first $n$ such neighbourhoods.
This finite selection eventually covers each point of $X\times Y$. $\blacksquare$
