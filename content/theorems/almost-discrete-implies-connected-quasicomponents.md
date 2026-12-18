---
name: 'Almost discrete spaces have connected quasicomponents'
kind: implication
hypotheses: [almost-discrete]
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.connectedQuasicomponents
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space has
[connected quasicomponents](../properties/connected-quasicomponents.md).

## Proof

Let $p$ be the nonisolated point. If $p\in\overline{\{x\}}$ then $p$
lies in the connected component of $x$, since this component is closed.
Otherwise $\{x\}$ is clopen. Indeed, its complement is a neighbourhood of
$p$ and is open at all its other points.

Given two points in different components, at least one therefore has a
clopen singleton. This singleton and its complement separate the points. $\blacksquare$
