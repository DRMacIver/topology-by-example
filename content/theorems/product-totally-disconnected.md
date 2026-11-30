---
name: A product of two nonempty spaces is totally disconnected iff both factors are
kind: transfer
operator: product
rule: iff-all
property: totally-disconnected
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.totallyDisconnectedSpace_prod_iff
references:
  - {source: willard, locator: "29.3"}
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is
[totally disconnected](../properties/totally-disconnected.md) if and only if $X$
and $Y$ are both totally disconnected.

## Proof

*If $X$ and $Y$ are totally disconnected.* Let $A \subseteq X \times Y$ be
connected. Its images under the two continuous projections are connected, so each
has at most one point. Since $A$ lies in the product of these two images, it has
at most one point.

*If $X \times Y$ is totally disconnected.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $e(x) = (x, y_0)$ is an
[embedding of $X$ in $X \times Y$](first-factor-embeds-in-product.md). If
$A \subseteq X$ is connected, then $e(A)$ is connected, being a continuous image,
so it has at most one point, and so does $A$, since $e$ is injective. In the same
way, a point $x_0$ of the nonempty space $X$ gives an
[embedding $y \mapsto (x_0, y)$ of $Y$ in $X \times Y$](second-factor-embeds-in-product.md), and
$Y$ is totally disconnected. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction
only: if $Y$ is empty, then $X \times Y$ is empty, and so totally disconnected, whatever $X$ is.
