---
name: A product of two nonempty spaces is functionally Hausdorff iff both factors are
kind: transfer
operator: product
rule: iff-all
property: functionally-hausdorff
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.functionallyHausdorffSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if $X$ and $Y$ are both functionally Hausdorff.

## Proof

*If $X$ and $Y$ are functionally Hausdorff.* Let $(x, y) \ne (x', y')$ in $X \times Y$. If $x \ne x'$, choose a continuous $f : X \to [0, 1]$ with $f(x) = 0$ and $f(x') = 1$; then $(u, v) \mapsto f(u)$ is continuous on $X \times Y$ and takes the value $0$ at $(x, y)$ and $1$ at $(x', y')$. If $y \ne y'$, use a function of the second coordinate in the same way.

*If $X \times Y$ is functionally Hausdorff.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. Let $x \ne x'$ in $X$. Then $(x, y_0) \ne (x', y_0)$, so there is a continuous $g : X \times Y \to [0, 1]$ with $g(x, y_0) = 0$ and $g(x', y_0) = 1$. The function $u \mapsto g(u, y_0)$ is continuous on $X$ and takes the value $0$ at $x$ and $1$ at $x'$. So $X$ is functionally Hausdorff. Exchanging the roles of $X$ and $Y$, with a point of the nonempty space $X$, gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so functionally Hausdorff, whatever $X$ is.
