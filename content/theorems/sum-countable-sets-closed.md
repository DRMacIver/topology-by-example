---
name: Every countable subset of a disjoint sum is closed iff this holds in both summands
kind: transfer
operator: sum
rule: iff-all
property: countable-sets-closed
status: lean
lean: TopologyByExample.SumExtendedTransfers.countableSetsClosed_sum_iff
---
## Statement

Every countable subset of the [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [closed](../properties/countable-sets-closed.md) if and only if the same holds in both $X$ and $Y$.

## Proof

*If every countable subset of $X$ and of $Y$ is closed.* Let $A \subseteq X \sqcup Y$ be countable. Then $A \cap X$ is countable, hence closed in $X$, and $A \cap Y$ is countable, hence closed in $Y$. Therefore $A$ is closed in $X \sqcup Y$.

*If every countable subset of $X \sqcup Y$ is closed.* A countable subset $A$ of $X$ is countable in $X \sqcup Y$, hence closed in $X \sqcup Y$, so $A = A \cap X$ is closed in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
