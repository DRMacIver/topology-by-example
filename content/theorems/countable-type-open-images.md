---
name: Countable type under open surjections
kind: general
concerns:
  properties: [countable-type]
status: lean
lean: TopologyByExample.CountableTypeSpace.image
---
## Statement

Let $f\colon X\to Y$ be a continuous open surjection.
Suppose that each compact set in $Y$ is contained in the image of a
compact set in $X$.
If $X$ is [of countable type](../properties/countable-type.md), then so is $Y$.

## Proof

The compact lifting assumption alone implies surjectivity by applying it to singletons.

Suppose $L$ is a compact set in $X$ with a countable outer base.
Its image is compact and the images of the base members are open
neighbourhoods of $f[L]$. They form an outer base since the preimage
of any open neighbourhood of $f[L]$ is an open neighbourhood of $L$.

For compact $K\subseteq Y$, choose a compact $M\subseteq X$ with
$K\subseteq f[M]$. Take $L$ as above containing $M$.
Then $K\subseteq f[L]$. $\blacksquare$
