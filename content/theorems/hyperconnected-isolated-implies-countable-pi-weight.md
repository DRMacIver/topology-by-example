---
name: An isolated point in a hyperconnected space gives a one-element $\pi$-base
kind: implication
hypotheses: [hyperconnected, has-isolated-point]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.HasIsolatedPoint.countablePiWeight_of_hyperconnected
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space with an
[isolated point](../properties/has-isolated-point.md) has
[countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Let $p$ be isolated. Every nonempty open set meets the open set $\{p\}$
and hence contains it. Thus $\{\{p\}\}$ is a $\pi$-base. $\blacksquare$
