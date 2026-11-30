---
name: A product of two nonempty spaces is zero-dimensional iff both factors are
kind: transfer
operator: product
rule: iff-all
property: zero-dimensional
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.zeroDimensionalSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is
[zero-dimensional](../properties/zero-dimensional.md) if and only if $X$ and $Y$
are both zero-dimensional.

## Proof

*If $X$ and $Y$ are zero-dimensional.* Let $W$ be open and $(x, y) \in W$. Some open
box $U \times V$ satisfies $(x, y) \in U \times V \subseteq W$. Choose sets $U'$
and $V'$, open and closed in $X$ and in $Y$, with $x \in U' \subseteq U$ and
$y \in V' \subseteq V$. Then $U' \times V'$ is open, and closed since its
complement $((X \setminus U') \times Y) \cup (X \times (Y \setminus V'))$ is open;
and $(x, y) \in U' \times V' \subseteq W$.

*If $X \times Y$ is zero-dimensional.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $e(x) = (x, y_0)$ is an
[embedding of $X$ in $X \times Y$](first-factor-embeds-in-product.md). Let $W$ be
open in $X$ and $x \in W$. Then $W = e^{-1}(W')$ for some open $W'$ of
$X \times Y$, and some set $U$, open and closed in $X \times Y$, satisfies
$e(x) \in U \subseteq W'$. Its preimage $e^{-1}(U)$ is open and closed in $X$, and
$x \in e^{-1}(U) \subseteq W$. In the same way, a point $x_0$ of the nonempty space
$X$ gives an [embedding $y \mapsto (x_0, y)$ of $Y$ in $X \times Y$](second-factor-embeds-in-product.md),
and $Y$ is zero-dimensional. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction
only: if $Y$ is empty, then $X \times Y$ is empty, and so zero-dimensional, whatever $X$ is.
