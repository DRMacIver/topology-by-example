---
name: Linearly orderable spaces with the countable chain condition are hereditarily Lindelöf
kind: implication
hypotheses: [linearly-orderable, countable-chain-condition]
conclusion: hereditarily-lindelof
axioms: []
status: lean
lean: TopologyByExample.hereditarilyLindelofSpace_of_linearlyOrderable_of_ccc
references:
  - source: engelking
    locator: "3.12.4(c)"
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md) is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Let $<$ be a linear order inducing the topology of $X$. It suffices to show that every
family $\mathcal{U}$ of open sets in $X$ has a countable subfamily with the same union
$W = \bigcup \mathcal{U}$.

By Zorn's lemma, choose a maximal pairwise disjoint family $\mathcal{S}$ of nonempty
open order-convex subsets of $X$ each contained in some member of $\mathcal{U}$. By the
countable chain condition, $\mathcal{S}$ is countable. For each $V \in \mathcal{S}$,
select $U_V \in \mathcal{U}$ with $V \subseteq U_V$, and set
$\mathcal{V}_0 = \{U_V : V \in \mathcal{S}\}$ and $R = W \setminus \bigcup \mathcal{V}_0$.

For each $x \in R$, choose an open order-convex neighbourhood $J_x$ of $x$ contained in
some $u_x \in \mathcal{U}$. Partition $R$ according to whether $L_x = J_x \cap (-\infty, x)$
and $R_x = J_x \cap (x, \infty)$ are empty:

- If both $L_x$ and $R_x$ are empty, then $\{x\} = J_x$ is open; by the countable chain
  condition there are only countably many such points, so their chosen sets $u_x$ form
  a countable subfamily.
- If both $L_x$ and $R_x$ are nonempty, maximality of $\mathcal{S}$ yields
  $V_1, V_2 \in \mathcal{S}$ meeting $L_x$ and $R_x$ respectively. Because no member of
  $\mathcal{S}$ contains any point of $R$, for a fixed pair $(V_1, V_2)$ every point
  $y$ in this piece lies strictly between $V_1$ and $V_2$; picking two distinct points
  $a < b$ in this piece (if two exist), order-convexity forces every $y \le a$ into
  $J_b \subseteq u_b$ and every $y > a$ into $J_a \subseteq u_a$. Thus at most two
  members of $\mathcal{U}$ cover the piece for each pair $(V_1, V_2) \in \mathcal{S}^2$.
- If $L_x = \emptyset$ and $R_x \ne \emptyset$, pick $V_2 \in \mathcal{S}$ meeting
  $R_x$. For any two points $x < y$ in the piece associated with $V_2$, order-convexity
  gives $[x, y) = J_x \cap (-\infty, y)$, which is open. A Zorn-lemma maximal pairwise
  disjoint family of such open half-open intervals is countable by the countable chain
  condition and supplies a countable coinitial subset of the piece, whose sets $u_x$
  cover the whole piece.
- The symmetric case $L_x \ne \emptyset$, $R_x = \emptyset$ is handled identically with
  half-open intervals $(x, y]$.

Combining $\mathcal{V}_0$ with the countably many countable subfamilies covering all
four pieces yields a countable subfamily of $\mathcal{U}$ with union $W$. $\blacksquare$
