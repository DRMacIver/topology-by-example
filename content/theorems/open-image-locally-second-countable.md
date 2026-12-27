---
name: "Local second countability under open continuous surjections"
kind: general
concerns: {properties: [locally-second-countable, second-countable]}
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.image
---
## Statement

Let $f\colon X\to Y$ be a continuous open surjection.
If $X$ is [locally second countable](../properties/locally-second-countable.md), then $Y$ is [locally second countable](../properties/locally-second-countable.md).

## Proof

Given $y\in Y$, take $x$ with $f(x)=y$. Since $f$ is open,
the image of every neighbourhood of $x$ is a neighbourhood of $y$.
Take the interior of a second countable neighbourhood of $x$.
Its image is a neighbourhood of $y$. The images of a countable base
of the interior are open and form a base for this image, since the
preimage of each open set is open. $\blacksquare$
