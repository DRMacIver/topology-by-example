---
name: "Local countable networks under open continuous surjections"
kind: general
concerns: {properties: [locally-countable-network, countable-network]}
status: lean
lean: TopologyByExample.LocallyCountableNetwork.image
---
## Statement

Let $f\colon X\to Y$ be a continuous open surjection.
If $X$ [locally has a countable network](../properties/locally-countable-network.md), then $Y$ [locally has a countable network](../properties/locally-countable-network.md).

## Proof

Given $y\in Y$, take $x$ with $f(x)=y$. Since $f$ is open,
the image of every neighbourhood of $x$ is a neighbourhood of $y$.
A countable network for a neighbourhood of $x$ gives one for its
image. For a point of the image in a relatively open set, take a
preimage point and refine the preimage of the open set at that point
by a network member. Its image is the required network member. $\blacksquare$
