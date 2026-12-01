---
name: Hausdorff images of compact locally connected spaces are locally connected
kind: general
status: lean
lean: TopologyByExample.locallyConnectedSpace_of_compact_surjective
---
## Statement

A Hausdorff continuous image of a compact locally connected space is
locally connected.

## Proof

Let $f:X\to Y$ be the continuous surjection. It is closed because $X$
is compact and $Y$ is Hausdorff, hence it is a quotient map. For an open
set $U\subseteq Y$, each component of $f^{-1}(U)$ is open, since $X$ is
locally connected. Its connected image lies in one component of $U$.
Thus the preimage of every component of $U$ is a union of open components
of $f^{-1}(U)$ and is open. The quotient property makes each component
of $U$ open, proving local connectedness. $\blacksquare$
