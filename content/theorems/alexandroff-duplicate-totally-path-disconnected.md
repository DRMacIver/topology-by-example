---
name: Total path disconnectedness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: totally-path-disconnected
status: lean
lean: TopologyByExample.AlexandroffDuplicate.totallyPathDisconnectedSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[totally path disconnected](../properties/totally-path-disconnected.md) if and only if $X$
is totally path disconnected.

## Proof

*If $X$ is totally path disconnected.* Let $\gamma : [0, 1] \to D(X)$ be a continuous
path. Its image $\gamma([0, 1])$ is connected. If $\gamma(0) = o(x)$ is an outer point,
then $\gamma([0, 1]) \subseteq \{o(x)\}$ because $\{o(x)\}$ is clopen, so
$\gamma(0) = \gamma(1)$. Otherwise $\gamma(0) = i(x)$ is an inner point, so
$\gamma([0, 1]) \subseteq i[X]$; then $p \circ \gamma$ is a path in $X$, hence constant,
and since $p$ is injective on $i[X]$ we get $\gamma(0) = \gamma(1)$.

*If $D(X)$ is totally path disconnected.* Any path $\gamma : [0, 1] \to X$ composes with
$i$ to give a path $i \circ \gamma$ in $D(X)$, which is constant; since $i$ is injective,
$\gamma$ is constant. $\blacksquare$
