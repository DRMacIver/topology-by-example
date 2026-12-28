---
name: "Dense continuous injections preserve ω-resolvability"
kind: general
concerns: {properties: [omega-resolvable]}
status: lean
lean: TopologyByExample.OmegaResolvableSpace.map
---
## Statement

Let $f:X\to Y$ be a continuous injection with dense range.
If $X$ is [ω-resolvable](../properties/omega-resolvable.md), then $Y$ is ω-resolvable.

## Proof

Images of pairwise disjoint sets are pairwise disjoint by injectivity.
Every nonempty open subset of $Y$ pulls back to a nonempty open
subset of $X$, so the images of dense sets are dense. $\blacksquare$
