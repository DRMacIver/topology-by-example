---
name: An isolated point in a hyperconnected space is dense
kind: implication
hypotheses: [hyperconnected, has-isolated-point]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.HasIsolatedPoint.denseIsolated_of_hyperconnected
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space with an
[isolated point](../properties/has-isolated-point.md) has a
[dense set of isolated points](../properties/dense-isolated-points.md).

## Proof

If $p$ is isolated, the singleton $\{p\}$ is a nonempty open set.
By hyperconnectedness every nonempty open set meets it and hence
contains $p$. $\blacksquare$
