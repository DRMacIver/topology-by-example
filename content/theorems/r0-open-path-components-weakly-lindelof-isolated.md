---
name: "Weak Lindelöfness and isolated points in R₀ spaces with open path components"
kind: general
concerns: {properties: [r0, open-path-components, weakly-lindelof, has-isolated-point]}
status: lean
lean: TopologyByExample.DispersionComponents.weak_paths_isolated
---
## Statement

Let $X$ be an [R₀](../properties/r0.md) space
that is [weakly Lindelöf](../properties/weakly-lindelof.md).
If $X$ has [open path components](../properties/open-path-components.md),
it has at most countably many
[isolated points](../properties/has-isolated-point.md).

## Proof

The [components are open](open-path-components-implies-open-components.md),
so the [bound on isolated points](r0-open-components-weakly-lindelof-isolated.md)
applies. $\blacksquare$
