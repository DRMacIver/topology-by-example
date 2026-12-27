---
name: 'Orbit repetitions of a compact contractible space larger than $2^{\mathfrak c}$'
aliases: ['Orbit repetitions of the cone over the binary cube of weight $2^{\mathfrak c}$']
family: orbit-repetitions
hypothesis: [compact, hausdorff, nonseparable, power-ccc, not-tight, large, contractible, not-locally-connected, nonhomogeneous, meagre-orbit, fsigma-orbits]
hypothesis_phrase: '$X$ is compact Hausdorff and contractible of size above $2^{\mathfrak c}$, lacks local connectedness and countable tightness, has $F_\sigma$ orbits including a meagre one, and $X^{\mathbb N}$ satisfies the countable chain condition'
order: 3
witness:
  X: TopologyByExample.OrbitRepetition.Fan (Set ℝ)
witness_proofs:
  nonseparable: TopologyByExample.OrbitRepetition.large_fan_not_separable
  power-ccc: TopologyByExample.OrbitRepetition.fan_powerCCC (Set ℝ)
  not-tight: 'by have : Uncountable (Set ℝ) := (Set.singleton_injective (α := ℝ)).uncountable; exact TopologyByExample.OrbitRepetition.fan_not_countablyTight (Set ℝ)'
  large: TopologyByExample.OrbitRepetition.large_fan_cardinality
  contractible: TopologyByExample.OrbitRepetition.fan_contractible (Set ℝ)
  not-locally-connected: TopologyByExample.OrbitRepetition.fan_not_locallyConnected (Set ℝ)
  nonhomogeneous: TopologyByExample.OrbitRepetition.fan_nonhomogeneous (Set ℝ)
  meagre-orbit: TopologyByExample.OrbitRepetition.fan_meagreOrbit (Set ℝ)
  fsigma-orbits: TopologyByExample.OrbitRepetition.fan_FsigmaOrbits (Set ℝ)
example: 'the cone $F_{\mathcal P(\mathbb R)}$ on the binary cube of weight $2^{\mathfrak c}$'
example_name: 'orbit repetitions of $F_{\mathcal P(\mathbb R)}$'
construction: base
lean:
  module: TopologyByExample.Spaces.OrbitRepetitionExamples
forms:
  subject: 'an orbit repetition space of a compact contractible factor larger than $2^{\mathfrak c}$'
---
## Definition

Take the [orbit repetition space](../../families/orbit-repetitions/index.md)
$R(X)$ for a nonseparable compact Hausdorff contractible space $X$ of size
above $2^{\mathfrak c}$. Assume $X$ lacks local connectedness and countable
tightness, has at least two orbits, all $F_\sigma$ and one meagre, and
$X^{\mathbb N}$ satisfies the countable chain condition.

Use for example the [cone](../../families/orbit-repetitions/results/cones.md)
$F_J$ for $J=\mathcal P(\mathbb R)$. This index set puts the cone above
the [separability threshold](../../families/orbit-repetitions/results/fan-separability.md)
and gives [uncountable tightness](../../families/orbit-repetitions/results/fan-tightness.md).
The [size of the cone](../../families/orbit-repetitions/results/fan-cardinality.md)
is $2^{2^{\mathfrak c}}$ and its power
[satisfies the countable chain condition](../../families/orbit-repetitions/results/fan-ccc.md).

## Description

The [nonseparable](../../families/orbit-repetitions/values/nonseparable.md)
space $R(X)$ satisfies the
[countable chain condition](../../families/orbit-repetitions/values/ccc.md)
and is [K-analytic](../../families/orbit-repetitions/values/k-analytic.md),
hence [Lindelöf](../../theorems/k-analytic-implies-lindelof.md).
It is [meagre](../../families/orbit-repetitions/values/meagre.md) and
[fails the Menger property](../../families/orbit-repetitions/values/not-menger.md).
