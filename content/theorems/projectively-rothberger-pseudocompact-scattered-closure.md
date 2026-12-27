---
name: Scattered closures in compact Hausdorff targets
kind: general
concerns: {properties: [projectively-rothberger, pseudocompact, compact, t2, scattered]}
status: lean
lean: TopologyByExample.ProjectivelyRothberger.scattered_closure
---
## Statement

Suppose $p:Y\to X$ and $f:X\to Z$ are continuous,
$Y$ is [pseudocompact](../properties/pseudocompact.md), $X$ is [projectively Rothberger](../properties/projectively-rothberger.md) and $Z$ is compact Hausdorff.
Then $\overline{f[p[Y]]}$ is [scattered](../properties/scattered.md).

## Proof

This closure is compact Hausdorff and
[functionally countable](projectively-rothberger-pseudocompact-closure.md),
which [forces scatteredness](compact-t2-functionally-countable-implies-scattered.md). $\blacksquare$
