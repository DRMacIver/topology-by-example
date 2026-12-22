---
name: Core compactness of a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: core-compact
status: lean
lean: TopologyByExample.PrivateExtension.coreCompactSpace_iff
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$ is [core-compact](../properties/core-compact.md) if and only if $X$ is.

## Proof

The space $X$ is a retract of $P(X)$ under the projection $\pi$, and retracts of core-compact spaces are core-compact.

Conversely, suppose $X$ is core-compact, and let $U\subseteq P(X)$ be an open neighbourhood of $y$. If $y$ is a leaf, the
open set $\{y\}$ lies in one member of every open cover of $U$. If $y\in X$, choose an open $V$ with
$y\in V\subseteq U\cap X$ such that every open cover of $U\cap X$ in $X$ has a finite subfamily covering $V$. Then
$\pi^{-1}(V)$ is an open neighbourhood of $y$ contained in $U$. Given an open cover of $U$, finitely many members cover
$V$. Each of them contains the leaves of the points of $X$ it contains, so they cover $\pi^{-1}(V)$. $\blacksquare$
