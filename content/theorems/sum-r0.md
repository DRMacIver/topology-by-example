---
name: A disjoint sum is R₀ iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: r0
status: lean
lean: TopologyByExample.r0Space_sum_iff
---
## Statement

$X \sqcup Y$ is [R₀](../properties/r0.md) if and only if $X$ and $Y$ are both R₀.

## Proof

*If $X$ and $Y$ are R₀.* The summands are closed, so the closure in $X \sqcup Y$ of a subset of $X$ is its closure in $X$, and likewise for $Y$. Let $p \in \overline{\{q\}}$. Then $p$ lies in the summand containing $q$, which is closed; exchanging the roles of $X$ and $Y$ if necessary, we may assume that this summand is $X$. So $p$ lies in the closure of $\{q\}$ in $X$. Since $X$ is R₀, $q$ lies in the closure of $\{p\}$ in $X$, which is $\overline{\{p\}}$.

*If $X \sqcup Y$ is R₀.* Each of $X$ and $Y$ is a subspace of $X \sqcup Y$, so it is R₀ by the theorem that [subspaces of R₀ spaces are R₀](subspace-r0.md). $\blacksquare$
