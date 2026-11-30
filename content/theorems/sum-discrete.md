---
name: A disjoint sum is discrete iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: discrete
status: lean
lean: TopologyByExample.discreteTopology_sum_iff
---
## Statement

$X \sqcup Y$ is [discrete](../properties/discrete.md) if and only if $X$ and $Y$ are both discrete.

## Proof

*If $X$ and $Y$ are discrete.* For every $W \subseteq X \sqcup Y$, the set $W \cap X$ is open in $X$ and $W \cap Y$ is open in $Y$, so $W$ is open.

*If $X \sqcup Y$ is discrete.* Every $A \subseteq X$ is open in $X \sqcup Y$, so $A = A \cap X$ is open in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
