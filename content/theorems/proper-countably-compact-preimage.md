---
name: Proper inverse images preserve countable compactness
kind: general
status: lean
lean: TopologyByExample.isCountablyCompact_preimage_of_isProperMap
concerns:
  properties: [countably-compact]
---
## Statement

If $f:X\to Y$ is a proper map and $A\subseteq Y$ is countably compact, then
$f^{-1}(A)$ is countably compact. Here a map is *proper* if it is continuous,
closed and has compact fibres.

## Proof

Let $\mathcal F$ be a countably generated proper filter supported on
$f^{-1}(A)$. Its image filter $f_*(\mathcal F)$ is countably generated, proper
and supported on $A$, so it has a cluster point $y\in A$.

Suppose no point of the compact fibre $f^{-1}(\{y\})$ is a cluster point of
$\mathcal F$. Each point of that fibre has an open neighbourhood disjoint
from some member of $\mathcal F$. Finitely many of these neighbourhoods
cover the fibre; their union $U$ is disjoint from a member $B\in\mathcal F$.
Since $f$ is closed, $V=Y\setminus f(X\setminus U)$ is an open neighbourhood
of $y$ and $f^{-1}(V)\subseteq U$. But the cluster-point property of $y$
requires $f(B)$ to meet $V$, contradicting $B\cap U=\varnothing$.

Thus the fibre contains a cluster point $x$ of $\mathcal F$. Since $y\in A$,
this point lies in $f^{-1}(A)$, proving countable compactness.
$\blacksquare$
