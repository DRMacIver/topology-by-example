---
name: 'Thinning convergent rows under $\alpha_3$, counting repetitions'
kind: general
concerns:
  properties: [alpha-3]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.thin
---
## Statement

Let $y_{ij}\to y$ as $j\to\infty$ for every $i$ in a space with
[$\alpha_3$](../properties/alpha-3.md). Repetitions are allowed.
There is a set $B\subseteq\mathbb{N}^2$ with infinitely many infinite
rows such that for every neighbourhood $U$ of $y$,
$$
 \{(i,j)\in B:y_{ij}\notin U\}
$$
is finite.

## Proof

Suppose first that infinitely many rows have finite range.
In each such row retain every position whose value belongs to all
neighbourhoods of $y$. Each of the finitely many excluded values
occurs only finitely often, so each retained row is infinite.

Otherwise use the infinitely many rows of infinite range. Take
positions one at a time, visiting every such row infinitely often
and always choosing a value different from all those already chosen.
The sets of chosen values in these rows are countably infinite and
converge to $y$. Apply $\alpha_3$ to them. Retain those chosen
positions whose values belong to the resulting convergent set.
Infinitely many rows still have infinitely many positions. Since all
chosen values are distinct, only finitely many retained positions
can have values outside any one neighbourhood of $y$. $\blacksquare$
