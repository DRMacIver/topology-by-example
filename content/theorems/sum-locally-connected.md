---
name: A disjoint sum is locally connected iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-connected
status: lean
lean: TopologyByExample.locallyConnectedSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [locally connected](../properties/locally-connected.md) if and
only if $X$ and $Y$ are both locally connected.

## Proof

The summands $X$ and $Y$ are open in $X \sqcup Y$, and each carries its own
topology as a subspace. So for $x \in X$, a set $N \subseteq X$ is a neighbourhood
of $x$ in $X$ exactly when it is a neighbourhood of $x$ in $X \sqcup Y$, and a
subset of $X$ is open, or connected, in $X$ exactly when it is so in
$X \sqcup Y$. The same holds for $Y$.

*If $X$ and $Y$ are locally connected.* Let $x \in X$, say, and let $N$ be a
neighbourhood of $x$ in $X \sqcup Y$. Then $N \cap X$ is a neighbourhood of $x$ in
$X$, so it contains an open connected set $U \ni x$ of $X$, which is open and
connected in $X \sqcup Y$ and lies in $N$.

*If $X \sqcup Y$ is locally connected.* Let $x \in X$, say, and let $N \subseteq X$
be a neighbourhood of $x$ in $X$. It is a neighbourhood of $x$ in $X \sqcup Y$, so
it contains an open connected set $U \ni x$ of $X \sqcup Y$. Then
$U \subseteq N \subseteq X$, so $U$ is open and connected in $X$. $\blacksquare$
