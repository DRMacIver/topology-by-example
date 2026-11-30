---
name: A disjoint sum is totally path disconnected iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: totally-path-disconnected
status: lean
lean: TopologyByExample.totallyPathDisconnectedSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [totally path disconnected](../properties/totally-path-disconnected.md) if and only if $X$ and $Y$ are both totally path disconnected.

## Proof

*If $X$ and $Y$ are totally path disconnected.* Let $\gamma : [0, 1] \to X \sqcup Y$ be a path. The set $\gamma^{-1}(X)$ is open and closed in the connected space $[0, 1]$, so it is empty or all of $[0, 1]$. So $\gamma$ takes all its values in one summand, say $X$, and it is then a path in $X$, since $X$ carries the subspace topology. So $\gamma$ is constant. The case of $Y$ is the same.

*If $X \sqcup Y$ is totally path disconnected.* A path in $X$, followed by the inclusion of $X$ in $X \sqcup Y$, is a path in $X \sqcup Y$, so it is constant. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
