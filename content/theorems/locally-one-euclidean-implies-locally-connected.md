---
name: A locally 1-Euclidean space is locally connected
kind: implication
hypotheses: [locally-one-euclidean]
conclusion: locally-connected
status: lean
lean: TopologyByExample.locallyConnectedSpace_of_charts
---
## Statement

Every [locally 1-Euclidean](../properties/locally-one-euclidean.md) space is [locally connected](../properties/locally-connected.md).

## Proof

Let $x$ be a point and $N$ a neighbourhood of $x$. Choose a homeomorphism $\varphi$ from an open neighbourhood $W$ of $x$ onto an open subset of $\mathbb{R}$. The set $\varphi(\operatorname{int}(N) \cap W)$ is an open subset of $\mathbb{R}$ containing $\varphi(x)$, so it contains an open interval $I$ about $\varphi(x)$. The set $\varphi^{-1}(I)$ is connected, because $\varphi$ is a homeomorphism and $I$ is connected. It is open in $W$, hence in the whole space, it contains $x$, and it lies in $N$. So every neighbourhood of $x$ contains a connected neighbourhood of $x$. $\blacksquare$
