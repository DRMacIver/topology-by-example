---
name: A one-point compactification is scattered iff the space is
kind: transfer
operator: one-point-compactification
rule: iff-all
property: scattered
status: lean
lean: TopologyByExample.scatteredSpace_onePoint_iff
---
## Statement

$X^*$ is [scattered](../properties/scattered.md) if and only if $X$ is scattered.

## Proof

*If $X$ is scattered.* Let $A \subseteq X^*$ be nonempty. If $A$ meets $X$, there are a point $a \in A \cap X$ and an open set $U$ of $X$ with $U \cap A \cap X = \{a\}$. The set $U$ is open in $X^*$ and lies in $X$, so $U \cap A = \{a\}$, and $a$ is isolated in $A$. Otherwise $A = \{\infty\}$, and its point is isolated in it, since $X^*$ is an open set meeting $A$ only in $\infty$.

*If $X^*$ is scattered.* The inclusion of $X$ in $X^*$ is injective and continuous, so $X$ is scattered, by the theorem that [a space mapping injectively and continuously into a scattered space is scattered](injective-continuous-scattered.md). $\blacksquare$
