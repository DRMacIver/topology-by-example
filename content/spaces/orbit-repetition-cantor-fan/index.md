---
name: Orbit repetitions of a compact metrizable contractible space with a meagre orbit
aliases: [Orbit repetitions of the Cantor fan]
family: orbit-repetitions
hypothesis: [compact, metrizable, second-countable, small, contractible, not-locally-connected, nonhomogeneous, meagre-orbit, fsigma-orbits]
hypothesis_phrase: '$X$ is compact metrizable and contractible but not locally connected, with all orbits $F_\sigma$ and some orbit meagre'
order: 1
witness:
  X: TopologyByExample.OrbitRepetition.Fan ℕ
witness_proofs:
  metrizable: TopologyByExample.OrbitRepetition.fan_metrizable ℕ
  second-countable: TopologyByExample.OrbitRepetition.fan_secondCountable ℕ
  small: TopologyByExample.OrbitRepetition.countable_fan_cardinality
  contractible: TopologyByExample.OrbitRepetition.fan_contractible ℕ
  not-locally-connected: TopologyByExample.OrbitRepetition.fan_not_locallyConnected ℕ
  nonhomogeneous: TopologyByExample.OrbitRepetition.fan_nonhomogeneous ℕ
  meagre-orbit: TopologyByExample.OrbitRepetition.fan_meagreOrbit ℕ
  fsigma-orbits: TopologyByExample.OrbitRepetition.fan_FsigmaOrbits ℕ
example: 'the Cantor fan $F_{\mathbb N}$'
example_name: orbit repetitions of the Cantor fan
construction: base
lean:
  module: TopologyByExample.Spaces.OrbitRepetitionExamples
forms:
  subject: an orbit repetition space of a compact metrizable contractible factor with a meagre orbit
---
## Definition

Take the [orbit repetition space](../../families/orbit-repetitions/index.md)
$R(X)$ for a compact metrizable contractible factor $X$ that fails local
connectedness. Assume it has at least two orbits, all $F_\sigma$ and
one meagre. The factor is second countable and has cardinality at most
$\mathfrak c$, since a countable base separates its points.

For example, the [Cantor fan](../../families/orbit-repetitions/results/cones.md)
$F_{\mathbb N}$ embeds in $[0,1]\times\mathbb R^{\mathbb N}$ by its
height and weighted coordinates, so it is metrizable and second countable.

## Description

This [metrizable](../../families/orbit-repetitions/values/metrizable.md)
space is [homogeneous](../../families/orbit-repetitions/values/homogeneous.md)
and [contractible](../../families/orbit-repetitions/values/contractible.md).
It [fails local connectedness](../../families/orbit-repetitions/values/not-locally-connected.md)
and is [meagre in itself](../../families/orbit-repetitions/values/meagre.md).
