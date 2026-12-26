---
name: 'Separable orbit repetitions of a compact contractible space of size $2^{\mathfrak c}$'
aliases: ['Orbit repetitions of the cone over the Cantor cube of weight $\mathfrak c$']
family: orbit-repetitions
hypothesis: [compact, hausdorff, separable, not-tight, two-to-c, contractible, not-locally-connected, nonhomogeneous, meagre-orbit, fsigma-orbits]
hypothesis_phrase: '$X$ is compact Hausdorff, separable and contractible of size $2^{\mathfrak c}$, lacks local connectedness and countable tightness, and has $F_\sigma$ orbits including a meagre one'
order: 2
witness:
  X: TopologyByExample.OrbitRepetition.Fan ℝ
witness_proofs:
  separable: TopologyByExample.OrbitRepetition.continuum_fan_separable
  not-tight: TopologyByExample.OrbitRepetition.fan_not_countablyTight ℝ
  two-to-c: TopologyByExample.OrbitRepetition.continuum_fan_cardinality
  contractible: TopologyByExample.OrbitRepetition.fan_contractible ℝ
  not-locally-connected: TopologyByExample.OrbitRepetition.fan_not_locallyConnected ℝ
  nonhomogeneous: TopologyByExample.OrbitRepetition.fan_nonhomogeneous ℝ
  meagre-orbit: TopologyByExample.OrbitRepetition.fan_meagreOrbit ℝ
  fsigma-orbits: TopologyByExample.OrbitRepetition.fan_FsigmaOrbits ℝ
example: 'the cone $F_{\mathbb R}$ on the binary cube of weight $\mathfrak c$'
example_name: 'orbit repetitions of $F_{\mathbb R}$'
construction: base
lean:
  module: TopologyByExample.Spaces.OrbitRepetitionExamples
forms:
  subject: 'a separable orbit repetition space of a compact contractible factor of size $2^{\mathfrak c}$'
---
## Definition

Take the [orbit repetition space](../../families/orbit-repetitions/index.md)
$R(X)$ where $X$ is compact Hausdorff, separable and contractible of
size $2^{\mathfrak c}$. Assume $X$ lacks local connectedness and
countable tightness, with at least two orbits, all $F_\sigma$ and one meagre.

An example is the [cone $F_{\mathbb R}$](../cantor-cube-continuum-cone/index.md).
Its [orbit structure](../../families/orbit-repetitions/results/cones.md),
[cardinality](../../families/orbit-repetitions/results/fan-cardinality.md),
[separability](../../families/orbit-repetitions/results/fan-separability.md)
and [tightness](../../families/orbit-repetitions/results/fan-tightness.md)
follow from the cone construction.

## Description

The space $R(X)$ is [separable](../../families/orbit-repetitions/values/separable.md)
and [has cardinality $2^{\mathfrak c}$](../../families/orbit-repetitions/values/two-to-c.md).
It is [contractible](../../families/orbit-repetitions/values/contractible.md)
and [lacks countable tightness](../../families/orbit-repetitions/values/not-tight.md).
