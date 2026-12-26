---
name: Pointwise countable type under open surjections
kind: general
concerns:
  properties: [pointwise-countable-type]
status: lean
lean: TopologyByExample.PointwiseCountableType.image
---
## Statement

Let $f\colon X\to Y$ be a continuous open surjection.
If $X$ is [of pointwise countable type](../properties/pointwise-countable-type.md), then so is $Y$.

## Proof

Suppose $L$ is a compact set in $X$ with a countable outer base.
Its image is compact and the images of the base members are open
neighbourhoods of $f[L]$. They form an outer base since the preimage
of any open neighbourhood of $f[L]$ is an open neighbourhood of $L$.

For any $y\in Y$, choose $x$ with $f(x)=y$ and take $L$ as above
containing $x$. Then $y\in f[L]$. $\blacksquare$
