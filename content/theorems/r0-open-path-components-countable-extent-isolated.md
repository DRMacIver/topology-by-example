---
name: "Countable extent and isolated points in R₀ spaces with open path components"
kind: general
concerns: {properties: [r0, open-path-components, countable-extent, has-isolated-point]}
status: lean
lean: TopologyByExample.DispersionComponents.extent_paths_isolated
---
## Statement

Let $X$ be an [R₀](../properties/r0.md) space
of [countable extent](../properties/countable-extent.md).
If $X$ has [open path components](../properties/open-path-components.md),
it has at most countably many
[isolated points](../properties/has-isolated-point.md).

## Proof

The [components are open](open-path-components-implies-open-components.md),
so the [bound on isolated points](r0-open-components-countable-extent-isolated.md)
applies. $\blacksquare$
