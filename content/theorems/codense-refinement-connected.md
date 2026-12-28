---
name: Codense refinements preserve connectedness
kind: general
concerns: {properties: [connected]}
status: lean
lean: TopologyByExample.LocalRefinement.preconnected_of_codense
---
## Statement

Let $X$ be [connected](../properties/connected.md) and $\mathcal I$
a [codense ideal](../glossary/maximal-codense-ideal.md) on $X$. Then
the topology with basis all $U\setminus E$ for $U$ open in $X$
and $E\in\mathcal I$ is connected.

## Proof

The indicator of any clopen set in the refinement is a continuous
map to the two-point discrete space. This space is regular, so the
indicator is [continuous on $X$](codense-refinement-regular-targets.md).
Hence the set was clopen in $X$ and is empty or the entire space.
$\blacksquare$
