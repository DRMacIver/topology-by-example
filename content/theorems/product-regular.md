---
name: A product of two nonempty spaces is regular iff both factors are
kind: transfer
operator: product
rule: iff-all
property: regular
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.regularSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [regular](../properties/regular.md) if and only if $X$ and $Y$ are both regular.

## Proof

*If $X$ and $Y$ are regular.* We use the [equivalent form](../properties/regular.md) of regularity: every neighbourhood of a point contains a closed neighbourhood of it. Let $W$ be a neighbourhood of $(x, y)$; it contains a basic open set $U \times V \ni (x, y)$. Choose closed neighbourhoods $C \subseteq U$ of $x$ and $D \subseteq V$ of $y$. Then $C \times D$ is a closed neighbourhood of $(x, y)$ contained in $W$.

*If $X \times Y$ is regular.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $x \mapsto (x, y_0)$ is an [embedding of $X$ in $X \times Y$](first-factor-embeds-in-product.md). So $X$ is regular, by the theorem that [subspaces of regular spaces are regular](subspace-regular.md). In the same way, a point $x_0$ of the nonempty space $X$ gives an [embedding $y \mapsto (x_0, y)$ of $Y$ in $X \times Y$](second-factor-embeds-in-product.md), so $Y$ is regular as well. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so regular, whatever $X$ is.
