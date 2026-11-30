---
name: A product of two nonempty spaces is completely metrizable iff both factors are
kind: transfer
operator: product
rule: iff-all
property: completely-metrizable
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.isCompletelyMetrizableSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [completely metrizable](../properties/completely-metrizable.md) if and only if $X$ and $Y$ are both completely metrizable.

## Proof

*If $X$ and $Y$ are completely metrizable.* Let $d_X$ and $d_Y$ be complete metrics inducing the topologies of $X$ and $Y$, and let
$$d\bigl((x, y), (x', y')\bigr) = \max\bigl(d_X(x, x'),\, d_Y(y, y')\bigr).$$
The proof that [a product of two nonempty spaces is metrizable iff both factors are](product-metrizable.md) shows that $d$ is a metric inducing the product topology. We show that $d$ is complete. If $\bigl((x_k, y_k)\bigr)$ is a Cauchy sequence for $d$, then $(x_k)$ is Cauchy for $d_X$ and $(y_k)$ for $d_Y$, since $d_X(x_k, x_l)$ and $d_Y(y_k, y_l)$ are at most $d\bigl((x_k, y_k), (x_l, y_l)\bigr)$. So $x_k \to x$ in $X$ and $y_k \to y$ in $Y$ for some $x$ and $y$, and then $d\bigl((x_k, y_k), (x, y)\bigr) \to 0$.

*If $X \times Y$ is completely metrizable.* Let $d$ be a complete metric inducing the topology of $X \times Y$. Since $X$ is nonempty, we may choose $x_0 \in X$, and since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $y \mapsto (x_0, y)$ is an [embedding of $Y$ in $X \times Y$](second-factor-embeds-in-product.md), so $Y$ is metrizable, by the theorem that [subspaces of metrizable spaces are metrizable](subspace-metrizable.md), and so $\{y_0\}$ is closed in $Y$, since [metrizable spaces are Hausdorff](metrizable-implies-t2.md). Hence $X \times \{y_0\}$ is closed in $X \times Y$, as the preimage of $\{y_0\}$ under the projection.

The map $e(x) = (x, y_0)$ is an [embedding of $X$ in $X \times Y$](first-factor-embeds-in-product.md) with image $X \times \{y_0\}$. So $d'(x, x') = d\bigl(e(x), e(x')\bigr)$ is a metric inducing the topology of $X$, and it is complete: if $(x_k)$ is Cauchy for $d'$, then $\bigl(e(x_k)\bigr)$ is Cauchy for $d$, so it converges in $X \times Y$, and its limit lies in the closed set $X \times \{y_0\}$, so it is $e(x)$ for some $x \in X$, and $x_k \to x$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so completely metrizable, whatever $X$ is.
