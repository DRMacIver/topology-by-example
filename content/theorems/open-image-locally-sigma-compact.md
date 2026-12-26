---
name: "Local σ-compactness under open continuous surjections"
kind: general
concerns: {properties: [locally-sigma-compact, sigma-compact]}
status: lean
lean: TopologyByExample.LocallySigmaCompactSpace.image
---
## Statement

Let $f\colon X\to Y$ be a continuous open surjection.
If $X$ is [locally σ-compact](../properties/locally-sigma-compact.md), then $Y$ is [locally σ-compact](../properties/locally-sigma-compact.md).

## Proof

Given $y\in Y$, take $x$ with $f(x)=y$. Since $f$ is open,
the image of every neighbourhood of $x$ is a neighbourhood of $y$.
Write a σ-compact neighbourhood of $x$ as a countable union of
compact sets. Their images are compact by continuity, so the image of
the neighbourhood is σ-compact. $\blacksquare$
