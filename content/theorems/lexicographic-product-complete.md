---
name: A lexicographic product of two complete linear orders is complete
kind: general
status: lean
lean: TopologyByExample.ProdLex.instCompleteLinearOrder
concerns:
  properties: [complete-linearly-orderable]
---
## Statement

If $A$ and $B$ are complete linear orders, then $A \times B$ with the
lexicographic order ($(a, b) < (c, d)$ iff $a < c$, or $a = c$ and $b < d$) is
a complete linear order.

## Proof

The lexicographic order is a linear order. We show that every subset
$S \subseteq A \times B$ has a least upper bound; greatest lower bounds follow
by applying this to the reversed orders of $A$ and $B$, whose lexicographic
product is the reverse of the lexicographic order.

If $S$ is empty, its least upper bound is $(\bot_A, \bot_B)$, the pair of least
elements. Otherwise let $a^*$ be the least upper bound in $A$ of the first
coordinates of the points of $S$.

*No point of $S$ has first coordinate $a^*$.* Then $(a^*, \bot_B)$ is an upper
bound of $S$, and it is the least: if $(a, b) < (a^*, \bot_B)$ then $a < a^*$,
so some point of $S$ has first coordinate greater than $a$ and lies above
$(a, b)$.

*Some point of $S$ has first coordinate $a^*$.* Let $b^*$ be the least upper
bound in $B$ of $\{b : (a^*, b) \in S\}$. Then $(a^*, b^*)$ is an upper bound of
$S$. Any upper bound has first coordinate at least $a^*$; an upper bound below
$(a^*, b^*)$ would be $(a^*, b)$ with $b < b^*$, but some $(a^*, b') \in S$ has
$b' > b$. So $(a^*, b^*)$ is the least upper bound. $\blacksquare$
