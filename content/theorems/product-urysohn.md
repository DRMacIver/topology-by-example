---
name: A product of two nonempty spaces is Urysohn iff both factors are
kind: transfer
operator: product
rule: iff-all
property: urysohn
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.t25Space_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [Urysohn](../properties/urysohn.md) if and only if $X$ and $Y$ are both Urysohn.

## Proof

*If $X$ and $Y$ are Urysohn.* Let $(x, y) \ne (x', y')$. If $x \ne x'$, choose open sets $U \ni x$ and $U' \ni x'$ of $X$ with disjoint closures. Then $U \times Y$ and $U' \times Y$ are open neighbourhoods of the two points, with closures inside the disjoint sets $\overline{U} \times Y$ and $\overline{U'} \times Y$ (which are closed). If $y \ne y'$, argue in the same way in the second coordinate.

*If $X \times Y$ is Urysohn.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $x \mapsto (x, y_0)$ is an embedding of $X$ in $X \times Y$: it is injective and continuous, and every open set $U \subseteq X$ is the preimage of the open set $U \times Y$, so the open sets of $X$ are exactly the preimages of the open sets of $X \times Y$. So $X$ is Urysohn, by the theorem that [subspaces of Urysohn spaces are Urysohn](subspace-urysohn.md). Exchanging the roles of $X$ and $Y$, using a point of the nonempty space $X$, gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so Urysohn, whatever $X$ is.
