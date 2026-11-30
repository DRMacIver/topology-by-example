---
name: A disjoint sum is totally disconnected iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: totally-disconnected
status: lean
lean: TopologyByExample.totallyDisconnectedSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [totally disconnected](../properties/totally-disconnected.md) if
and only if $X$ and $Y$ are both totally disconnected.

## Proof

Each summand carries its own topology as a subspace of $X \sqcup Y$, so a subset
of $X$ is connected in $X$ exactly when it is connected in $X \sqcup Y$, and the
same holds for $Y$.

*If $X$ and $Y$ are totally disconnected.* Let $A \subseteq X \sqcup Y$ be
connected. The summand $X$ is open and closed in $X \sqcup Y$, so by the theorem
that [a preconnected set meeting a clopen set lies in it](preconnected-subset-clopen.md),
$A \subseteq X$ or $A \cap X = \emptyset$, that is, $A$ lies in $X$ or in $Y$. It
is then a connected subset of that summand, so it has at most one point.

*If $X \sqcup Y$ is totally disconnected.* A connected subset of $X$ is a connected
subset of $X \sqcup Y$, so it has at most one point; and likewise for $Y$.
$\blacksquare$
