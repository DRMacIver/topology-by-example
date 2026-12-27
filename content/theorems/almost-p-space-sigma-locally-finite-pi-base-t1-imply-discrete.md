---
name: '$T_1$ almost P-spaces with a σ-locally finite $\pi$-base are discrete'
kind: implication
hypotheses: [t1, almost-p-space, sigma-locally-finite-pi-base]
conclusion: discrete
status: lean
lean: TopologyByExample.AlmostPSpace.discrete_of_piBase
---
## Statement

A [$T_1$](../properties/t1.md) [almost P-space](../properties/almost-p-space.md)
with a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
is [discrete](../properties/discrete.md).

## Proof

The [saturation test](almost-p-space-sigma-locally-finite-pi-base-criterion.md)
makes every $\uparrow x$ have nonempty interior. By $T_1$ this
saturation is just $\{x\}$, so every singleton is open. $\blacksquare$
