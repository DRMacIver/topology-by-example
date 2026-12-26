---
name: "The local Lindelöf property under open continuous surjections"
kind: general
concerns: {properties: [locally-lindelof, lindelof]}
status: lean
lean: TopologyByExample.LocallyLindelofSpace.image
---
## Statement

Let $f\colon X\to Y$ be a continuous open surjection.
If $X$ is [locally Lindelöf](../properties/locally-lindelof.md), then $Y$ is [locally Lindelöf](../properties/locally-lindelof.md).

## Proof

Given $y\in Y$, take $x$ with $f(x)=y$. Since $f$ is open,
the image of every neighbourhood of $x$ is a neighbourhood of $y$.
Take a Lindelöf neighbourhood of $x$. An open cover of its image
pulls back to an open cover of the neighbourhood. A countable subcover
there gives a countable subcover of the image. $\blacksquare$
