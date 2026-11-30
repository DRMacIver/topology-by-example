---
name: A product of two nonempty spaces is T₀ iff both factors are
kind: transfer
operator: product
rule: iff-all
property: t0
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.t0Space_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [T₀](../properties/t0.md) if and only if $X$ and $Y$ are both T₀.

## Proof

*If $X$ and $Y$ are T₀.* Let $(x, y) \ne (x', y')$. If $x \ne x'$, some open set $U$ of $X$ contains exactly one of $x$ and $x'$, and then $U \times Y$ contains exactly one of the two points. If $y \ne y'$, use $X \times V$ in the same way.

*If $X \times Y$ is T₀.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $x \mapsto (x, y_0)$ is an embedding of $X$ in $X \times Y$: it is injective and continuous, and every open set $U \subseteq X$ is the preimage of the open set $U \times Y$, so the open sets of $X$ are exactly the preimages of the open sets of $X \times Y$. So $X$ is T₀, by the theorem that [subspaces of T₀ spaces are T₀](subspace-t0.md). Exchanging the roles of $X$ and $Y$, using a point of the nonempty space $X$, gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so T₀, whatever $X$ is.
