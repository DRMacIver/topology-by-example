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

If $X$ and $Y$ are metrizable, so is $X \times Y$.

## Proof

Let $d_X$, $d_Y$ induce the topologies and put
$d((x, y), (x', y')) = \max(d_X(x, x'), d_Y(y, y'))$, a metric. Its balls are the
boxes $B(x, r) \times B(y, r)$. Every such box is open in the product topology,
and every open box $U \times V$ containing $(x, y)$ contains
$B(x, r) \times B(y, r)$ for small $r > 0$; so the $d$-balls form a base of the
product topology. $\blacksquare$
