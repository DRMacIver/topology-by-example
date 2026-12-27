---
name: Extremal disconnectedness lifts through local homeomorphisms
kind: general
concerns: {properties: [extremally-disconnected]}
status: lean
lean: TopologyByExample.ExtremallyDisconnectedCovers.extremallyDisconnected
---
## Statement

If $p:E\to X$ is a local homeomorphism and $X$ is
[extremally disconnected](../properties/extremally-disconnected.md),
then $E$ is extremally disconnected.

## Proof

Let $U$ be open in $E$. Cover $E$ by open sets $V$ on which $p$
is a homeomorphism onto an open subset of $X$. On each such set,
$$
V\cap\overline U
= V\cap p^{-1}\bigl(\overline{p(U\cap V)}\bigr).
$$
Indeed, the left side is the closure of $U\cap V$ in $V$, and the
homeomorphism carries it to the closure of $p(U\cap V)$ in $p(V)$.

The set $p(U\cap V)$ is open in $X$, so its closure is open. Hence
$V\cap\overline U$ is open for each $V$, and their union $\overline U$
is open. $\blacksquare$
