---
name: Countable dimension for graphs over a zero-dimensional space
kind: general
concerns: {properties: [zero-dimensional, countable-dimensional]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.countable_dimensional
---
## Statement

Suppose $D$ is [zero-dimensional](../properties/zero-dimensional.md)
and $Y$ is [countable-dimensional](../properties/countable-dimensional.md).
Every subspace $X\subseteq D\times Y$ on which the first projection
is injective is countable-dimensional.

## Proof

Cover $Y$ by countably many zero-dimensional subspaces and pull
the cover back along the vertical projection. Each preimage is
a subspace of a product of two zero-dimensional spaces. Traces
of products of clopen basic sets give a clopen base there. $\blacksquare$
