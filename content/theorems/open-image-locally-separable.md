---
name: "Local separability under open continuous surjections"
kind: general
concerns: {properties: [locally-separable, separable]}
status: lean
lean: TopologyByExample.LocallySeparableSpace.image
---
## Statement

Let $f\colon X\to Y$ be a continuous open surjection.
If $X$ is [locally separable](../properties/locally-separable.md), then $Y$ is [locally separable](../properties/locally-separable.md).

## Proof

Given $y\in Y$, take $x$ with $f(x)=y$. Since $f$ is open,
the image of every neighbourhood of $x$ is a neighbourhood of $y$.
Choose a countable dense subset of a separable neighbourhood of $x$.
Its image is dense in the image of that neighbourhood by continuity. $\blacksquare$
