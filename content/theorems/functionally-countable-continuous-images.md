---
name: Functional countability passes to continuous images
kind: general
concerns: {properties: [functionally-countable]}
status: lean
lean: TopologyByExample.FunctionallyCountable.image
---
## Statement

Every continuous image of a [functionally countable](../properties/functionally-countable.md) space is functionally countable.

## Proof

Let $p\colon X\to Y$ be a continuous surjection and $f\colon Y\to\mathbb R$
continuous. The range of $f$ is the range of $f\circ p$, so it is countable
when $X$ is functionally countable. $\blacksquare$
