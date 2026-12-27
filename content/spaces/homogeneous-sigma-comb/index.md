---
name: 'Weakly contractible homogeneous $\Sigma$-products failing semilocal contractibility'
aliases: ['Homogeneous $\Sigma$-product of the comb']
family: homogeneous-sigma-products
hypothesis: [compact, metrizable, second-countable, game, sequentially-compact, weak, not-locally-connected, not-pointed, power-fixed, continuum]
hypothesis_phrase: '$X$ is compact metrizable and weakly contractible but not locally connected, $X^{\mathbb N}$ has the fixed-point property and the maximum of $|X|$ and $|I|$ is $\mathfrak c$'
order: 3
witness:
  X: TopologyByExample.CombSpace
  I: ℝ
witness_proofs:
  game: TopologyByExample.WSpace.of_first
  weak: TopologyByExample.HomogeneousSigma.comb_weak
  not-locally-connected: TopologyByExample.CombSpace.not_locallyConnectedSpace
  not-pointed: TopologyByExample.HomogeneousSigma.comb_not_pointed
  power-fixed: TopologyByExample.HomogeneousSigma.comb_power_fixed ℕ
  continuum: TopologyByExample.HomogeneousSigma.small_factor
example: 'the comb space, with $I=\mathbb R$'
example_name: 'the homogeneous $\Sigma$-product of the comb'
construction: base
lean:
  module: TopologyByExample.Spaces.HomogeneousSigmaExamples
forms:
  subject: 'a weakly contractible homogeneous $\Sigma$-product failing semilocal contractibility'
---
## Definition

Take the [homogeneous $\Sigma$-product](../../families/homogeneous-sigma-products/index.md)
$S(X,I)$ for a compact metrizable, weakly contractible space $X$
that is not locally connected. Require that $X^{\mathbb N}$ have
the fixed-point property and $\max\{|X|,|I|\}=\mathfrak c$.

For example, use the [comb](../comb-space/index.md) and
$I=\mathbb R$. The comb is [contractible](../comb-space/results/contractible.md)
but [not locally connected](../comb-space/locally-connected.md).
Every [power of the comb](../../theorems/comb-powers-fixed.md)
has the fixed-point property.

## Description

Since pointed contractions to every point would give
[local contractions](../../theorems/pointed-contractions-imply-lc.md)
and hence [local path connectedness](../../theorems/lc-implies-locally-path-connected.md),
$X$ lacks a pointed contraction to some point. Thus $S(X,I)$ is
[weakly contractible](../../families/homogeneous-sigma-products/values/weakly-contractible.md)
but [not semilocally contractible](../../families/homogeneous-sigma-products/values/not-semilocally-contractible.md).
It is [homogeneous](../../families/homogeneous-sigma-products/values/homogeneous.md),
[$\omega$-bounded](../../families/homogeneous-sigma-products/values/omega-bounded.md)
and has the [fixed-point property](../../families/homogeneous-sigma-products/values/fixed-points.md).
