---
name: An open extension is scattered iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: scattered
status: lean
lean: TopologyByExample.OpenExtension.scatteredSpace_iff
---
## Statement

$X^{\triangledown}$ is [scattered](../properties/scattered.md) if and only if $X$ is scattered.

## Proof

*If $X$ is scattered.* Let $A \subseteq X^{\triangledown}$ be nonempty. If $A = \{p\}$, then $p$ is isolated in $A$. Otherwise $A \cap X$ is a nonempty subset of $X$, so some $a \in A \cap X$ has an open neighbourhood $U$ in $X$ with $U \cap A = \{a\}$. The set $U$ is open in $X^{\triangledown}$, so $a$ is isolated in $A$.

*If $X^{\triangledown}$ is scattered.* By the theorem that [$X$ is an open subspace of $X^{\triangledown}$](open-extension-open-subspace.md), $X$ is a subspace of $X^{\triangledown}$, and a nonempty subset of $X$ has a point isolated in it in $X^{\triangledown}$, hence in $X$. $\blacksquare$
