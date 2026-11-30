---
name: A disjoint sum is locally path connected iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [locally path connected](../properties/locally-path-connected.md)
if and only if $X$ and $Y$ are both locally path connected.

## Proof

The summands $X$ and $Y$ are open in $X \sqcup Y$, and each carries its own
topology as a subspace. So for $x \in X$, a set $N \subseteq X$ is a neighbourhood
of $x$ in $X$ exactly when it is a neighbourhood of $x$ in $X \sqcup Y$, and a
subset of $X$ is path connected in $X$ exactly when it is path connected in
$X \sqcup Y$: a map from $[0, 1]$ with values in $X$ is continuous into $X$
exactly when it is continuous into $X \sqcup Y$. The same holds for $Y$.

*If $X$ and $Y$ are locally path connected.* Let $x \in X$, say, and let $N$ be a
neighbourhood of $x$ in $X \sqcup Y$. Then $N \cap X$ is a neighbourhood of $x$ in
$X$, so it contains a path connected neighbourhood $M$ of $x$ in $X$, which is a
path connected neighbourhood of $x$ in $X \sqcup Y$ and lies in $N$.

*If $X \sqcup Y$ is locally path connected.* Let $x \in X$, say, and let
$N \subseteq X$ be a neighbourhood of $x$ in $X$. It is a neighbourhood of $x$ in
$X \sqcup Y$, so it contains a path connected neighbourhood $M$ of $x$ in
$X \sqcup Y$. Then $M \subseteq N \subseteq X$, so $M$ is a path connected
neighbourhood of $x$ in $X$. $\blacksquare$
