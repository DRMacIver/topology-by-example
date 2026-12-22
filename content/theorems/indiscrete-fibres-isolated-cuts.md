---
name: Cut points over a quotient with only nonclosed isolated cuts
kind: general
concerns: {properties: [has-cut-point, has-isolated-point, has-closed-point]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.isolated_of_cut
---
## Statement

Suppose the Kolmogorov quotient of $Y$ is homeomorphic to a space
$X$ such that every point whose deletion leaves a disconnected
subspace is isolated and nonclosed. If $Y$ has a
[cut point](../properties/has-cut-point.md), it has an
[isolated point](../properties/has-isolated-point.md).

## Proof

A cut point of $Y$ lies alone in its fibre over a point whose
deletion disconnects $X$, by the
[punctured quotient argument](indiscrete-fibres-closed-cuts.md).
The image point is isolated. Its singleton preimage is open.
$\blacksquare$
