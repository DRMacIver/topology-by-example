---
name: Local relative compactness and fence envelopes
kind: transfer
operator: fence-envelope
rule: iff-all
property: locally-relatively-compact
status: lean
lean: TopologyByExample.FenceEnvelope.locallyRelativelyCompactSpace_iff
---
## Statement

The [fence envelope](../operators/fence-envelope.md) $E(X)$ is
[locally relatively compact](../properties/locally-relatively-compact.md)
if and only if $X$ is locally relatively compact.

## Proof

*If $X$ is locally relatively compact.* Let $F_m$ consist of columns $0$
through $m$. Each column is a continuous image of the compact space
$X^*$, so $F_m$ is compact. The fence condition makes $F_m$ open for
odd $m$ and closed for even $m$. Thus $F_{2n+2}$ is a closed compact
neighbourhood of every point in column $n$, since it contains $F_{2n+1}$.

For $x\in X$ choose an open neighbourhood $U$ of $x$ and a closed compact
neighbourhood $K$ with $U\subseteq K$. Put
$T_b=\{\infty\}\cup\{n\in\mathbb N:n\ge b\}$. Then $T_3\times U$
is open in $E(X)$ since $U$ is open in $X^*$ and the first numbered
column of the tail is odd. It lies inside $T_2\times K$.
The latter set is closed since $K$ is closed in $X^*$ and the last
numbered column before the tail is odd. It is compact as the continuous
image of the compact product $T_2\times K$ in $\mathbb N^*\times X$.
This gives a closed compact neighbourhood of $(\infty,x)$.

*If $E(X)$ is locally relatively compact.* For each $x\in X$ intersect a
closed compact neighbourhood of $(\infty,x)$ with the
[closed limit column](fence-envelope-closed-subspace.md). This gives a
closed compact neighbourhood of $x$ in the copy of $X$. $\blacksquare$
