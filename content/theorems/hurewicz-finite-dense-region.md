---
name: A region with finite dense selections in Hurewicz spaces
kind: general
concerns:
  properties: [hurewicz, second-category, countable-pi-weight]
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.finite_dense_region
---
## Statement

Let $X$ be [Hurewicz](../properties/hurewicz.md) with an open subspace $Y$
of the [second category](../properties/second-category.md).
Suppose $Y$ has a countable family $\mathcal B$ of nonempty open sets
such that each nonempty open set in $Y$ has a member of $\mathcal B$
in its closure. Then there is a nonempty open set $W$ in $X$ such that
every open cover of $X$ has a finite subfamily whose union has closure
containing $\overline W$.

## Proof

Otherwise, for each $B\in\mathcal B$, choose an open cover of $X$ for
which no finite subunion has closure containing $\overline B$ in $X$.
List these covers so that each $B$ occurs infinitely often. By
[indexed Hurewicz selection](hurewicz-indexed-selections.md), we can
take a finite subunion $V_n$ from the $n$th cover so that each point
belongs to all sufficiently late $V_n$.

The closed sets
$$
C_m=Y\cap\bigcap_{n\ge m}\overline{V_n}
$$
cover $Y$. Some $C_m$ has nonempty interior in $Y$, so the closure of
that interior in $Y$ contains some $B\in\mathcal B$. Thus $B\subseteq C_m$.
Take any $n\ge m$ at which $B$ occurs. Then
$\overline B\subseteq\overline{V_n}$ in $X$, contrary to the choice
of the cover. $\blacksquare$
