---
name: A closed extension is scattered iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: scattered
status: lean
lean: TopologyByExample.ClosedExtension.scatteredSpace_iff
---
## Statement

$X^+$ is [scattered](../properties/scattered.md) if and only if $X$ is scattered.

## Proof

*If $X$ is scattered.* Let $A \subseteq X^+$ be nonempty. If $p \in A$, then $p$ is isolated in $A$, since $\{p\}$ is open. Otherwise $A$ is a nonempty subset of $X$, so there are a point $a \in A$ and an open set $U$ of $X$ with $U \cap A = \{a\}$. The set $U \cup \{p\}$ is open in $X^+$, and since $p \notin A$, it meets $A$ only in $a$. So $a$ is isolated in $A$.

*If $X^+$ is scattered.* The inclusion of $X$ in $X^+$ is injective and continuous, since $X$ is a [subspace of $X^+$](closed-extension-closed-subspace.md). So $X$ is scattered, by the theorem that [a space mapping injectively and continuously into a scattered space is scattered](injective-continuous-scattered.md). $\blacksquare$
