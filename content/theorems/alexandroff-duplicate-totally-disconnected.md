---
name: Total disconnectedness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: totally-disconnected
status: lean
lean: TopologyByExample.AlexandroffDuplicate.totallyDisconnectedSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[totally disconnected](../properties/totally-disconnected.md) if and only if $X$ is
totally disconnected.

## Proof

*If $X$ is totally disconnected.* Let $C \subseteq D(X)$ be connected. If $C$ is empty it
has at most one point. If $C$ contains an outer point $o(x)$, then $C \subseteq \{o(x)\}$
because $\{o(x)\}$ is clopen in $D(X)$. Otherwise $C \subseteq i[X]$, so $p[C]$ is a
connected subset of $X$ and therefore has at most one point; since $p$ is injective on
$i[X]$, $C$ has at most one point.

*If $D(X)$ is totally disconnected.* For any connected subset $C \subseteq X$, the
continuous image $i[C]$ is connected in $D(X)$ and hence has at most one point; since $i$
is injective, $C$ has at most one point. $\blacksquare$
