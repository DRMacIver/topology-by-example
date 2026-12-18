---
name: "Countable extent and isolated points in R₀ spaces with open components"
kind: general
concerns: {properties: [r0, open-components, countable-extent, has-isolated-point]}
status: lean
lean: TopologyByExample.DispersionComponents.extent_isolated
---
## Statement

Let $X$ be an [R₀](../properties/r0.md) space
of [countable extent](../properties/countable-extent.md).
If $X$ has [open components](../properties/open-components.md),
it has at most countably many
[isolated points](../properties/has-isolated-point.md).

## Proof

For an isolated point $x$ the singleton $\{x\}$ is clopen. Indeed,
any $y$ in its closure must lie in every open set containing $x$ by
the R₀ axiom, in particular in $\{x\}$. Thus $\{x\}$ is a component.

There are [only countably many clopen singletons](countable-extent-open-components-clopen-singletons.md),
so the set of isolated points is countable. $\blacksquare$
