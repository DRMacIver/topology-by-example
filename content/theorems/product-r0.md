---
name: A product of two nonempty spaces is R₀ iff both factors are
kind: transfer
operator: product
rule: iff-all
property: r0
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.r0Space_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [R₀](../properties/r0.md) if and only if $X$ and $Y$ are both R₀.

## Proof

*If $X$ and $Y$ are R₀.* Let $(x, y) \in \overline{\{(x', y')\}}$. Since the projections are continuous, $x \in \overline{\{x'\}}$ and $y \in \overline{\{y'\}}$, so $x' \in \overline{\{x\}}$ and $y' \in \overline{\{y\}}$. Every basic open set $U \times V$ containing $(x', y')$ then has $x \in U$ and $y \in V$, so it contains $(x, y)$. Hence $(x', y') \in \overline{\{(x, y)\}}$.

*If $X \times Y$ is R₀.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $x \mapsto (x, y_0)$ is an [embedding of $X$ in $X \times Y$](first-factor-embeds-in-product.md). So $X$ is R₀, by the theorem that [subspaces of R₀ spaces are R₀](subspace-r0.md). In the same way, a point $x_0$ of the nonempty space $X$ gives an [embedding $y \mapsto (x_0, y)$ of $Y$ in $X \times Y$](second-factor-embeds-in-product.md), so $Y$ is R₀ as well. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so R₀, whatever $X$ is.
