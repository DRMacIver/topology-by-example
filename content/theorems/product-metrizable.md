---
name: A product of two metrizable spaces is metrizable
kind: transfer
operator: product
rule: all-implies
property: metrizable
axioms: []
status: lean
lean: instance
---
## Statement

If $X$ and $Y$ are metrizable, then so is $X \times Y$.

## Proof

Let $d_X$ and $d_Y$ be metrics inducing the topologies of $X$ and $Y$, and define
$$d\bigl((x, y), (x', y')\bigr) = \max\bigl(d_X(x, x'),\, d_Y(y, y')\bigr).$$
This is a metric on $X \times Y$. It is symmetric, and it vanishes exactly
when $x = x'$ and $y = y'$. For the triangle inequality, let $p = (x, y)$,
$p' = (x', y')$ and $p'' = (x'', y'')$; then
$d_X(x, x'') \le d_X(x, x') + d_X(x', x'') \le d(p, p') + d(p', p'')$, likewise
$d_Y(y, y'') \le d(p, p') + d(p', p'')$, and so
$d(p, p'') \le d(p, p') + d(p', p'')$. The $d$-ball of radius $r$ about $(x, y)$
is the box $B(x, r) \times B(y, r)$ of the $d_X$-ball and the $d_Y$-ball. We show that the balls of $d$ form a base of
the product topology.

- Each ball $B(x, r) \times B(y, r)$ is an open box, so it is open in the product
  topology.
- Let $W$ be open in the product topology and $(x, y) \in W$. Then $W$ contains
  an open box $U \times V$ containing $(x, y)$, and for small $r > 0$ we have
  $B(x, r) \subseteq U$ and $B(y, r) \subseteq V$. So the ball of radius $r$
  about $(x, y)$ lies in $W$.

Hence $d$ induces the product topology. $\blacksquare$
