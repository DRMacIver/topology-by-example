---
name: A product of two nonempty spaces is metrizable iff both factors are
kind: transfer
operator: product
rule: iff-all
property: metrizable
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
axioms: []
status: lean
lean: TopologyByExample.metrizableSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [metrizable](../properties/metrizable.md) if and only if $X$ and $Y$ are both metrizable.

## Proof

*If $X$ and $Y$ are metrizable.* Let $d_X$ and $d_Y$ be metrics inducing the topologies of $X$ and $Y$, and define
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

Hence $d$ induces the product topology.

*If $X \times Y$ is metrizable.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $x \mapsto (x, y_0)$ is an [embedding of $X$ in $X \times Y$](first-factor-embeds-in-product.md). So $X$ is metrizable, by the theorem that [subspaces of metrizable spaces are metrizable](subspace-metrizable.md). In the same way, a point $x_0$ of the nonempty space $X$ gives an [embedding $y \mapsto (x_0, y)$ of $Y$ in $X \times Y$](second-factor-embeds-in-product.md), so $Y$ is metrizable as well. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so metrizable, whatever $X$ is.
