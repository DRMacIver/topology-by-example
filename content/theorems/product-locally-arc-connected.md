---
name: The product of two locally arc connected spaces is locally arc connected
kind: transfer
operator: product
rule: all-implies
property: locally-arc-connected
status: lean
lean: instance
---
## Statement

The product of two
[locally arc connected](../properties/locally-arc-connected.md) spaces is
locally arc connected.

## Proof

Let $(x, y) \in W$ with $W \subseteq X \times Y$ open. Choose open
neighbourhoods $U$ of $x$ in $X$ and $V$ of $y$ in $Y$ with
$U \times V \subseteq W$. Because $X$ and $Y$ are locally arc connected, there
are open arc-connected neighbourhoods $U' \subseteq U$ of $x$ and
$V' \subseteq V$ of $y$. Then $U' \times V'$ is an open neighbourhood of
$(x, y)$ inside $W$, and it is arc connected since
[the product of two arc connected spaces is arc connected](product-arc-connected.md).
$\blacksquare$
