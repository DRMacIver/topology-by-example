---
name: 'Countable order in a sequence of refinements bounds Lindelöf degree'
kind: general
concerns: {properties: [t1, meta-lindelof, submetacompact]}
status: lean
lean: TopologyByExample.RankedP.degree_of_layers
---
## Statement

Let $X$ be a [$T_1$ space](../properties/t1.md) of extent at most
$\mathfrak c$. Suppose every open cover admits a sequence of open
refinements, each covering $X$, such that every point belongs to at
most countably many members of some refinement in the sequence.
Then $L(X)\le\mathfrak c$.

## Proof

Take such a sequence for a given cover. Fix one refinement
$\mathcal V$ and let $Y$ consist of the points belonging to at
most countably many of its members.

Choose a maximal subset $D$ of $Y$ meeting each member of
$\mathcal V$ in at most one point. Unions of chains preserve
this condition, so Zorn's lemma applies. Since $\mathcal V$
is an open cover and points are closed, $D$ is closed discrete
in $X$. Hence $|D|\le\mathfrak c$.

By maximality the members of $\mathcal V$ meeting $D$ cover
$Y$. There are at most $\mathfrak c$ such members since each
point of $D$ belongs to at most countably many. For each choose
a containing member of the original cover.

Combining the choices for the countably many refinements gives
a subcover of size at most $\mathfrak c$. $\blacksquare$
