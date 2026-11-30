---
name: A product of two nonempty spaces is T₁ iff both factors are
kind: transfer
operator: product
rule: iff-all
property: t1
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.t1Space_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [T₁](../properties/t1.md) if and only if $X$ and $Y$ are both T₁.

## Proof

*If $X$ and $Y$ are T₁.* The complement of a point $(x, y)$ is $((X \setminus \{x\}) \times Y) \cup (X \times (Y \setminus \{y\}))$, a union of two open sets.

*If $X \times Y$ is T₁.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $x \mapsto (x, y_0)$ is an embedding of $X$ in $X \times Y$: it is injective and continuous, and every open set $U \subseteq X$ is the preimage of the open set $U \times Y$, so the open sets of $X$ are exactly the preimages of the open sets of $X \times Y$. So $X$ is T₁, by the theorem that [subspaces of T₁ spaces are T₁](subspace-t1.md). Exchanging the roles of $X$ and $Y$, using a point of the nonempty space $X$, gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so T₁, whatever $X$ is.
