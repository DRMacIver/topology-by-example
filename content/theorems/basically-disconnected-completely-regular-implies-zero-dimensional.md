---
name: 'Completely regular basically disconnected spaces are zero-dimensional'
kind: implication
hypotheses: [basically-disconnected, completely-regular]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.SatC.zeroDimensional_of_basicallyDisconnected
---
## Statement

Every [basically disconnected](../properties/basically-disconnected.md)
[completely regular](../properties/completely-regular.md) space is
[zero-dimensional](../properties/zero-dimensional.md). Consequently, if the space is also T₀, it is
[totally separated](zero-dimensional-t0-implies-totally-separated.md), hence totally disconnected and punctiform.

## Proof

Let $x\in U$ with $U$ open. By complete regularity there is a continuous $f:X\to[0,1]$ with $f(x)=0$ and $f=1$
off $U$. The set $C=\{y : f(y)<\tfrac12\}$ is a cozero set, the non-zero set of the continuous function
$\max(\tfrac12-f,0)$. Since $X$ is basically disconnected, $\overline C$ is open; it is also closed, so it is
clopen. It contains $x$, and $\overline C\subseteq\{f\le\tfrac12\}\subseteq U$, because the latter set is closed
and contains $C$ and $f=1$ off $U$. Thus every neighbourhood of $x$ contains a clopen neighbourhood. $\blacksquare$
