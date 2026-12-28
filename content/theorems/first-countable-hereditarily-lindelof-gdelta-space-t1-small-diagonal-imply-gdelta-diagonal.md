---
name: Small diagonals in first-countable hereditarily Lindelöf spaces
kind: implication
hypotheses: [first-countable, hereditarily-lindelof, gdelta-space, t1, small-diagonal]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.SmallDiagonal.isGdelta_of_hereditarilyLindelof
references:
- source: gruenhage-small-diagonal
  locator: Theorem 3.6
  note: "Stated for regular T₁ spaces, where hereditary Lindelöfness makes every closed set a Gδ."
---
## Statement

Suppose $X$ is [first countable](../properties/first-countable.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) and
[$T_1$](../properties/t1.md), and every [closed set is $G_\delta$](../properties/gdelta-space.md).
If $X$ has a [small diagonal](../properties/small-diagonal.md), then it has
a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md).

## Proof

Fix a countable open local base $\mathcal B(x)$ at each $x\in X$.
We claim that some countable family of open sets separates ordered
pairs, meaning that for each $x\ne y$ some member contains $x$ and misses $y$.

Otherwise, for each $\alpha<\omega_1$ in turn choose a pair
$(x_\alpha,y_\alpha)$ of distinct points such that no member of
$\bigcup_{\beta<\alpha}\mathcal B(x_\beta)$ contains $x_\alpha$
while missing $y_\alpha$. The pairs cannot repeat, since
$\mathcal B(x_\alpha)$ contains a set missing $y_\alpha$ by $T_1$.

Take an uncountable subfamily whose closure misses the diagonal.
For each retained $\alpha$ choose $U_\alpha\in\mathcal B(x_\alpha)$
whose square misses the entire subfamily. Countably many of these
sets cover its first coordinates by hereditary Lindelöfness. Take a
retained index $\alpha$ beyond all indices in the countable subcover.
For some $\beta<\alpha$ we have $x_\alpha\in U_\beta$, whence
$y_\alpha\in U_\beta$ by construction, a contradiction.

For each member $U$ of the resulting countable separating family,
the set
$$
((X\setminus U)\times X)\cup (X\times U)
$$
is $G_\delta$, since $X\setminus U$ is. Intersecting these sets
gives exactly the diagonal. $\blacksquare$
