---
name: The line is completely normal
status: lean
lean: TopologyByExample.SorgenfreyLine.instCompletelyNormalSpace
order: 6
references:
  - {source: steen-seebach-2e, locator: "Example 51"}
---
## Statement

Let $A, B \subseteq \mathbb{S}$ satisfy $\overline{A} \cap B = \emptyset$ and
$A \cap \overline{B} = \emptyset$. Then $A$ and $B$ have disjoint
neighbourhoods: there are disjoint open sets $U \supseteq A$ and $V \supseteq B$.

## Proof

Let $x \in A$. Then $x \notin \overline{B}$, and $\mathbb{S} \setminus \overline{B}$
is open, so it contains a basic interval containing $x$, and hence an interval
$[x, b_x)$ with $b_x > x$. Thus $[x, b_x) \cap B = \emptyset$. Likewise, for each
$y \in B$ choose $c_y > y$ with $[y, c_y) \cap A = \emptyset$. Let
$$U = \bigcup_{x \in A} [x, b_x), \qquad V = \bigcup_{y \in B} [y, c_y).$$
These are open sets with $A \subseteq U$ and $B \subseteq V$.

We show that $U \cap V = \emptyset$. Suppose that $[x, b_x)$ and $[y, c_y)$
meet, where $x \in A$ and $y \in B$, and let $z$ be a common point. If
$x \le y$, then $y \le z < b_x$, so $y \in [x, b_x)$, contradicting
$[x, b_x) \cap B = \emptyset$. If $y \le x$, then likewise $x \in [y, c_y)$,
contradicting $[y, c_y) \cap A = \emptyset$. $\blacksquare$

In particular, taking $A$ and $B$ closed, any two disjoint closed subsets of
$\mathbb{S}$ have disjoint open neighbourhoods.
