---
name: A lexicographic product of two complete linear orders is complete
kind: general
status: lean
lean: TopologyByExample.ProdLex.exists_isLUB_and_exists_isGLB
concerns:
  properties: [complete-linearly-orderable]
---
## Statement

Let $A$ and $B$ be complete linear orders, and order $A \times B$
lexicographically: $(a, b) < (c, d)$ if $a < c$, or $a = c$ and $b < d$. Then
every subset of $A \times B$ has a least upper bound and a greatest lower bound
in this order.

## Proof

We show that every subset
$S \subseteq A \times B$ has a least upper bound. Greatest lower bounds then
follow by applying this to the reversed orders of $A$ and $B$. These are complete
linear orders, since reversing an order exchanges least upper bounds and greatest
lower bounds, and their lexicographic product is the reverse of the lexicographic
order on $A \times B$: in it $(a, b)$ precedes $(c, d)$ exactly when $c < a$, or
$c = a$ and $d < b$, that is, when $(c, d) < (a, b)$.
So a least upper bound of $S$ for the reversed order is a greatest lower bound
of $S$.

If $S$ is empty, its least upper bound is $(\bot_A, \bot_B)$, the pair of least
elements. Otherwise let $a^*$ be the least upper bound in $A$ of the first
coordinates of the points of $S$. There are two cases.

*No point of $S$ has first coordinate $a^*$.* Then every point of $S$ has first
coordinate less than $a^*$, so $(a^*, \bot_B)$ is an upper bound of $S$. It is the
least. Let $(a, b) < (a^*, \bot_B)$. Then $a < a^*$, so some point of $S$ has
first coordinate greater than $a$, and this point lies above $(a, b)$.

*Some point of $S$ has first coordinate $a^*$.* Let $b^*$ be the least upper
bound in $B$ of $\{b : (a^*, b) \in S\}$. Then $(a^*, b^*)$ is an upper bound of
$S$. It is the least. An upper bound $(c, d)$ has $c \ge a^*$, since $c$ is an upper
bound of the first coordinates of the points of $S$. So a smaller upper
bound would have $c = a^*$ and $d < b^*$. But then some $(a^*, b') \in S$ has
$b' > d$, so $(c, d)$ is not an upper bound. $\blacksquare$
