---
name: A disjoint sum has Gδ points iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: gdelta-points
status: lean
lean: TopologyByExample.SumExtendedTransfers.gDeltaPoints_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has [$G_\delta$ points](../properties/gdelta-points.md) if and only if both $X$ and $Y$ do.

## Proof

*If $X$ and $Y$ have $G_\delta$ points.* For $x \in X$, write $\{x\} = \bigcap_n U_n$ with each $U_n$ open in $X$; since $X$ is open in $X \sqcup Y$, each $U_n$ is open in $X \sqcup Y$, so $\{x\}$ is a $G_\delta$ set in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ handles points of $Y$.

*If $X \sqcup Y$ has $G_\delta$ points.* For $x \in X$, intersecting a countable family of open sets in $X \sqcup Y$ with intersection $\{x\}$ against $X$ expresses $\{x\}$ as a $G_\delta$ set in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
