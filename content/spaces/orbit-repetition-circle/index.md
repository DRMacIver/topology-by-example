---
name: Orbit repetitions of a disconnected compact metrizable space with open orbits
aliases: [Orbit repetitions of the circle with an isolated point]
family: orbit-repetitions
hypothesis: [compact, metrizable, second-countable, small, nonhomogeneous, open-orbits, disconnected, not-totally-disconnected]
hypothesis_phrase: '$X$ is compact metrizable and disconnected, has several open orbits covering $X$, and contains a connected subset with more than one point'
order: 4
witness:
  X: TopologyByExample.OrbitRepetition.AugmentedCircle
witness_proofs:
  metrizable: TopologyByExample.OrbitRepetition.augmentedCircle_metrizable
  second-countable: TopologyByExample.OrbitRepetition.augmentedCircle_secondCountable
  small: TopologyByExample.OrbitRepetition.augmentedCircle_cardinality
  nonhomogeneous: TopologyByExample.OrbitRepetition.augmentedCircle_not_homogeneous
  open-orbits: TopologyByExample.OrbitRepetition.augmentedCircle_openOrbits
  disconnected: TopologyByExample.OrbitRepetition.augmentedCircle_disconnected
  not-totally-disconnected: TopologyByExample.OrbitRepetition.augmentedCircle_not_totallyDisconnected
example: 'the disjoint sum of a circle and an isolated point'
example_name: orbit repetitions of the circle with an isolated point
construction: base
lean:
  module: TopologyByExample.Spaces.OrbitRepetitionExamples
forms:
  subject: an orbit repetition space of a disconnected compact metrizable factor with open orbits
---
## Definition

Take the [orbit repetition space](../../families/orbit-repetitions/index.md)
$R(X)$ where $X$ is compact metrizable, disconnected and has a connected
subset with more than one point. Assume there are at least two orbits,
each open. A compact metrizable space is second countable, hence has
at most $\mathfrak c$ points since the base separates points.

For example, take a [circle](../circle/index.md) and adjoin one isolated
point by disjoint sum. Every homeomorphism fixes the unique isolated
point, and rotations are transitive on the circle. These are the two
orbits, both open and closed.

## Description

This [homogeneous](../../families/orbit-repetitions/values/homogeneous.md)
space is [Polish](../../families/orbit-repetitions/results/dichotomy.md)
and [disconnected](../../families/orbit-repetitions/values/disconnected.md),
yet [contains a connected subset with more than one point](../../families/orbit-repetitions/values/not-totally-disconnected.md).
It is [nowhere locally compact](../../families/orbit-repetitions/values/nowhere-locally-compact.md).
