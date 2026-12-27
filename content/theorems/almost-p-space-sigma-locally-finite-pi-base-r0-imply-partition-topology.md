---
name: '$R_0$ almost P-spaces with a σ-locally finite $\pi$-base are partition spaces'
kind: implication
hypotheses: [r0, almost-p-space, sigma-locally-finite-pi-base]
conclusion: partition-topology
status: lean
lean: TopologyByExample.AlmostPSpace.partition_of_piBase
---
## Statement

An [$R_0$](../properties/r0.md) [almost P-space](../properties/almost-p-space.md)
with a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
has a [partition topology](../properties/partition-topology.md).

## Proof

By $R_0$ the saturation $\uparrow x$ equals $\overline{\{x\}}$.
All its points have exactly the same open neighbourhoods as $x$.
By the [saturation test](almost-p-space-sigma-locally-finite-pi-base-criterion.md),
$\uparrow x$ contains a nonempty open set. Any such set must contain
all of $\uparrow x$, which is therefore open. The resulting equivalence
classes partition the space and form a base. $\blacksquare$
