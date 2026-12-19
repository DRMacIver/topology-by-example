---
name: "Weak Lindelöfness and isolated points in R₀ spaces with open components"
kind: general
concerns: {properties: [r0, open-components, weakly-lindelof, has-isolated-point]}
status: lean
lean: TopologyByExample.DispersionComponents.weak_isolated
---
## Statement

Let $X$ be an [R₀](../properties/r0.md) space
that is [weakly Lindelöf](../properties/weakly-lindelof.md).
If $X$ has [open components](../properties/open-components.md),
it has at most countably many
[isolated points](../properties/has-isolated-point.md).

## Proof

For an isolated point $x$ the singleton $\{x\}$ is clopen. Indeed,
any $y$ in its closure must lie in every open set containing $x$ by
the R₀ axiom, in particular in $\{x\}$. Thus $\{x\}$ is a component.

The open components form a
[countable partition](weakly-lindelof-open-partitions.md).
Distinct isolated points therefore lie in distinct members of a
countable family. $\blacksquare$
