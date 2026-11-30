---
name: A product of two nonempty spaces is completely regular iff both factors are
kind: transfer
operator: product
rule: iff-all
property: completely-regular
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.completelyRegularSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [completely regular](../properties/completely-regular.md) if and only if $X$ and $Y$ are both completely regular.

## Proof

*If $X$ and $Y$ are completely regular.* Let $F$ be closed and $(x, y) \notin F$. Some basic open set $U \times V$ contains $(x, y)$ and misses $F$. Choose continuous $f : X \to [0, 1]$ with $f(x) = 0$ and $f = 1$ on $X \setminus U$, and $g : Y \to [0, 1]$ with $g(y) = 0$ and $g = 1$ on $Y \setminus V$. Then $h(p, q) = \max(f(p), g(q))$ is continuous, $h(x, y) = 0$, and $h = 1$ on $F$, since a point $(p, q) \in F$ has $p \notin U$ or $q \notin V$.

*If $X \times Y$ is completely regular.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $x \mapsto (x, y_0)$ is an [embedding of $X$ in $X \times Y$](first-factor-embeds-in-product.md). So $X$ is completely regular, by the theorem that [subspaces of completely regular spaces are completely regular](subspace-completely-regular.md). In the same way, a point $x_0$ of the nonempty space $X$ gives an [embedding $y \mapsto (x_0, y)$ of $Y$ in $X \times Y$](second-factor-embeds-in-product.md), so $Y$ is completely regular as well. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so completely regular, whatever $X$ is.
