---
name: A product of two nonempty spaces is Hausdorff iff both factors are
kind: transfer
operator: product
rule: iff-all
property: t2
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
axioms: []
status: lean
lean: TopologyByExample.t2Space_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [Hausdorff](../properties/t2.md) if and only if $X$ and $Y$ are both Hausdorff.

## Proof

*If $X$ and $Y$ are Hausdorff.* Let $(x, y) \ne (x', y')$ in $X \times Y$. Then $x \ne x'$ or $y \ne y'$. If
$x \ne x'$, choose disjoint open sets $U \ni x$ and $U' \ni x'$ in $X$; then
$U \times Y$ and $U' \times Y$ are disjoint open neighbourhoods of $(x, y)$ and
$(x', y')$. If $y \ne y'$, choose disjoint open sets $V \ni y$ and $V' \ni y'$
in $Y$; then $X \times V$ and $X \times V'$ are disjoint open neighbourhoods of
the two points.

*If $X \times Y$ is Hausdorff.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $x \mapsto (x, y_0)$ is an [embedding of $X$ in $X \times Y$](first-factor-embeds-in-product.md). So $X$ is Hausdorff, by the theorem that [subspaces of Hausdorff spaces are Hausdorff](subspace-t2.md). In the same way, a point $x_0$ of the nonempty space $X$ gives an [embedding $y \mapsto (x_0, y)$ of $Y$ in $X \times Y$](second-factor-embeds-in-product.md), so $Y$ is Hausdorff as well. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so Hausdorff, whatever $X$ is.
