---
name: Hausdorff continuous images of compact perfectly normal spaces
kind: general
status: lean
lean: TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_image
concerns:
  properties: [compact, perfectly-normal, t2]
---
## Statement

A Hausdorff continuous image of a compact [perfectly normal](../properties/perfectly-normal.md) space is perfectly normal.

## Proof

Let $f : X \to Y$ be a continuous surjection from a compact perfectly normal space $X$ onto a Hausdorff space $Y$. As a continuous image of $X$, the space $Y$ is compact, and being Hausdorff it is normal.

Let $U \subseteq Y$ be open. Because $X$ is [perfectly normal](perfectly-normal-iff-normal-closed-g-delta.md), the open preimage $f^{-1}(U)$ is a countable union of closed subsets of $X$, and since $X$ is compact each of those closed subsets is compact. Their images under $f$ are compact and therefore closed in the Hausdorff space $Y$, and because $f$ is surjective their union is $f(f^{-1}(U)) = U$. Thus every open subset of $Y$ is an $F_\sigma$, so every closed subset of $Y$ is a $G_\delta$. Together with normality, this shows that $Y$ is [perfectly normal](perfectly-normal-iff-normal-closed-g-delta.md). $\blacksquare$
