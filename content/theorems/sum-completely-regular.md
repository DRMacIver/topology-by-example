---
name: A disjoint sum is completely regular iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: completely-regular
status: lean
lean: TopologyByExample.completelyRegularSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [completely regular](../properties/completely-regular.md) if and only if $X$ and $Y$ are both completely regular.

## Proof

*If $X$ and $Y$ are completely regular.* Let $F \subseteq X \sqcup Y$ be closed and $p \notin F$. Exchanging the roles of $X$ and $Y$ if necessary, we may assume that $p \in X$. The set $F \cap X$ is closed in $X$ and does not contain $p$, so there is a continuous $f : X \to [0, 1]$ with $f(p) = 0$ and $f = 1$ on $F \cap X$. Extend $f$ by $1$ on $Y$. The extension is continuous on each of the open sets $X$ and $Y$, hence continuous, and it is $0$ at $p$ and $1$ on $F$.

*If $X \sqcup Y$ is completely regular.* Each of $X$ and $Y$ is a subspace of $X \sqcup Y$, so it is completely regular by the theorem that [subspaces of completely regular spaces are completely regular](subspace-completely-regular.md). $\blacksquare$
