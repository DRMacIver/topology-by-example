---
name: A product of two nonempty spaces is locally relatively compact iff both factors are
kind: transfer
operator: product
rule: iff-all
property: locally-relatively-compact
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.locallyRelativelyCompactSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [locally relatively compact](../properties/locally-relatively-compact.md) if and only if $X$ and $Y$ are both locally relatively compact.

## Proof

For $U \subseteq X$ and $V \subseteq Y$, the closure of $U \times V$ in $X \times Y$ is $\overline{U} \times \overline{V}$.

*If $X$ and $Y$ are locally relatively compact.* Let $(x, y) \in X \times Y$. Choose open sets $U \ni x$ of $X$ and $V \ni y$ of $Y$ with compact closures. Then $U \times V$ is an open set containing $(x, y)$, and its closure $\overline{U} \times \overline{V}$ is compact, as a product of two compact sets.

*If $X \times Y$ is locally relatively compact.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. Let $x \in X$, and let $W$ be an open set containing $(x, y_0)$ with $\overline{W}$ compact. Then $W$ contains an open box $U \times V$ with $x \in U$ and $y_0 \in V$. Its closure $\overline{U} \times \overline{V}$ is a closed subset of the compact set $\overline{W}$, so it is compact. Since $V$ is nonempty, $\overline{U}$ is the image of $\overline{U} \times \overline{V}$ under the projection to $X$, so it is compact, as a continuous image of a compact set. So $U$ is an open set containing $x$ with compact closure. Exchanging the roles of $X$ and $Y$, with a point of the nonempty space $X$, gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so locally relatively compact, whatever $X$ is.
