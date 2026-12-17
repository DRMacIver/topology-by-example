---
name: The product of two locally injectively path connected spaces is locally injectively path connected
kind: transfer
operator: product
rule: all-implies
property: locally-injectively-path-connected
status: lean
lean: instance
---
## Statement

The product of two
[locally injectively path connected](../properties/locally-injectively-path-connected.md) spaces is
locally injectively path connected.

## Proof

Let $(x, y) \in W$ with $W \subseteq X \times Y$ open. Choose open
neighbourhoods $U$ of $x$ in $X$ and $V$ of $y$ in $Y$ with
$U \times V \subseteq W$. Because $X$ and $Y$ are locally injectively path connected, there
are open injectively path connected neighbourhoods $U' \subseteq U$ of $x$ and
$V' \subseteq V$ of $y$. Then $U' \times V'$ is an open neighbourhood of
$(x, y)$ inside $W$, and it is injectively path connected since
[the product of two injectively path connected spaces is injectively path connected](product-injectively-path-connected.md).
$\blacksquare$
