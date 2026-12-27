---
name: Surjections inducing the domain topology are proper
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.proper_of_inducing
---
## Statement

Suppose $f:X\to Y$ is onto and the open sets of $X$ are precisely the
inverse images of open sets of $Y$. Then $f$ is continuous and closed
with [compact](../properties/compact.md) fibres.

## Proof

Continuity follows from the hypothesis. Every closed set of $X$ is
the inverse image of a closed set of $Y$ and maps onto that closed set.
The fibres have the indiscrete topology and hence are compact. $\blacksquare$
