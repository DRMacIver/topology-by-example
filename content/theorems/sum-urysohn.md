---
name: A disjoint sum is Urysohn iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: urysohn
status: lean
lean: TopologyByExample.t25Space_sum_iff
---
## Statement

$X \sqcup Y$ is [Urysohn](../properties/urysohn.md) if and only if $X$ and $Y$ are both Urysohn.

## Proof

*If $X$ and $Y$ are Urysohn.* The summands are clopen, so open sets of a summand are open in $X \sqcup Y$, and their closures in $X \sqcup Y$ are their closures in the summand. Let $p \ne q$ in $X \sqcup Y$. If both lie in $X$, open neighbourhoods in $X$ with disjoint closures in $X$ serve in $X \sqcup Y$; likewise if both lie in $Y$. If $p \in X$ and $q \in Y$, the open sets $X$ and $Y$ are their own closures and are disjoint.

*If $X \sqcup Y$ is Urysohn.* Each of $X$ and $Y$ is a subspace of $X \sqcup Y$, so it is Urysohn by the theorem that [subspaces of Urysohn spaces are Urysohn](subspace-urysohn.md). $\blacksquare$
