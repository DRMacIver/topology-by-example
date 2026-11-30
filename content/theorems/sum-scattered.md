---
name: A disjoint sum is scattered iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: scattered
status: lean
lean: TopologyByExample.scatteredSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [scattered](../properties/scattered.md) if and only if $X$ and $Y$ are both scattered.

## Proof

*If $X$ and $Y$ are scattered.* Let $A \subseteq X \sqcup Y$ be nonempty. Then $A \cap X$ or $A \cap Y$ is nonempty, say $A \cap X$; the other case is the same with $Y$ in place of $X$. Since $X$ is scattered, there are a point $a \in A \cap X$ and an open set $U$ of $X$ with $U \cap A \cap X = \{a\}$. The set $U$ is open in $X \sqcup Y$ and lies in $X$, so $U \cap A = \{a\}$, and $a$ is isolated in $A$.

*If $X \sqcup Y$ is scattered.* The inclusions of $X$ and of $Y$ in $X \sqcup Y$ are injective and continuous, so $X$ and $Y$ are scattered, by the theorem that [a space mapping injectively and continuously into a scattered space is scattered](injective-continuous-scattered.md). $\blacksquare$
