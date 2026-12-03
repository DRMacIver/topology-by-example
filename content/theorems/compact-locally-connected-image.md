---
name: Hausdorff images of compact locally connected spaces are locally connected
kind: general
status: lean
lean: TopologyByExample.locallyConnectedSpace_of_compact_surjective
---
## Statement

A Hausdorff continuous image of a compact [locally connected](../properties/locally-connected.md) space is locally connected.

## Proof

Let $f : X \to Y$ be a continuous surjection from a compact locally connected space $X$ onto a Hausdorff space $Y$. Because $X$ is compact and $Y$ is Hausdorff, $f$ is a closed map, and since it is surjective it is a quotient map.

Let $U \subseteq Y$ be open, and let $C$ be a connected component of $U$. Because $X$ is [locally connected](../properties/locally-connected.md), every connected component of the open set $f^{-1}(U)$ is open in $X$. If a connected component $K$ of $f^{-1}(U)$ meets $f^{-1}(C)$, then the connected set $f(K) \subseteq U$ meets $C$ and therefore lies in $C$, giving $K \subseteq f^{-1}(C)$. Hence $f^{-1}(C)$ is a union of connected components of $f^{-1}(U)$, so $f^{-1}(C)$ is open in $X$. Since $f$ is a quotient map, $C$ is open in $Y$. Every connected component of every open subset of $Y$ is open, so $Y$ is [locally connected](../properties/locally-connected.md). $\blacksquare$
