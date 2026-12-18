---
name: A disjoint sum is locally arc-connected iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-arc-connected
status: lean
lean: TopologyByExample.SumExtendedTransfers.locallyArcConnectedSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [locally arc-connected](../properties/locally-arc-connected.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are locally arc-connected.* Given an open neighbourhood $U$ of $x \in X$ in $X \sqcup Y$, choose an open arc-connected neighbourhood $V \subseteq U \cap X$ of $x$ in $X$. Because $X$ is open in $X \sqcup Y$, $V$ is an open arc-connected neighbourhood of $x$ inside $U$ in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ handles points of $Y$.

*If $X \sqcup Y$ is locally arc-connected.* Given an open neighbourhood $U$ of $x$ in $X$, the set $U$ is open in $X \sqcup Y$, hence contains an open arc-connected neighbourhood $V$ of $x$ in $X \sqcup Y$. Since $V \subseteq U \subseteq X$, the subspace $V$ is an open arc-connected neighbourhood of $x$ in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
