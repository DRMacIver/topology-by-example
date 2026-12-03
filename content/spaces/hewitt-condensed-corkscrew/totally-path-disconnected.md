---
value: true
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.totallyPathDisconnectedSpace
---
Let $\gamma : I \to X$ be a continuous path. Its image $K = \gamma(I)$ is compact and connected, so $K$ is [scattered](results/compact-subspaces.md). Moreover, $X$ is $T_1$: for any $x \in X$ and $i < \omega_1$, the preimage $q_i^{-1}(\{x\})$ contains at most three points (at most one ordinary point and the two ends $a^-, a^+$) and is therefore closed in $T_i$. Thus $K$ is a scattered $T_1$ space and hence [totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md). Being connected, $K$ has at most one point, so $\gamma$ is constant. $\blacksquare$
