---
name: Isolated points in open components
kind: implication
hypotheses: [open-components, dense-isolated-points, r0]
conclusion: discrete
status: lean
lean: TopologyByExample.discrete_of_openComponents_denseIsolated
lean_proof: '@TopologyByExample.discrete_of_openComponents_denseIsolated X t h3 h1 h2'
---
## Statement

An [$R_0$](../properties/r0.md) space with
[open components](../properties/open-components.md) and
[dense isolated points](../properties/dense-isolated-points.md)
is [discrete](../properties/discrete.md).

## Proof

Every component is open, so it contains an isolated point $p$.
In an $R_0$ space every point of $\overline{\{p\}}$ lies in every
neighbourhood of $p$, in particular in the open set $\{p\}$.
Thus $\{p\}$ is clopen. By [connectedness](preconnected-subset-clopen.md)
it is the entire component.
All components are therefore open singletons. $\blacksquare$
