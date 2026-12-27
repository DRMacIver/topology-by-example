---
name: 'Homogeneous $\Sigma$-products with fixed points and an unbounded real function'
aliases: ['Homogeneous $\Sigma$-product of the complete Erdős dispersion space']
family: homogeneous-sigma-products
hypothesis: [metrizable, second-countable, game, connected, pathless, power-fixed, not-pseudocompact, continuum]
hypothesis_phrase: '$X$ is connected, totally path disconnected, separable metrizable and not pseudocompact, $X^{\mathbb N}$ has the fixed-point property and the maximum of $|X|$ and $|I|$ is $\mathfrak c$'
order: 1
witness:
  X: TopologyByExample.CompleteErdosInfinity
  I: ℝ
witness_proofs:
  game: TopologyByExample.WSpace.of_first
  pathless: TopologyByExample.HomogeneousSigma.erdos_pathless
  power-fixed: TopologyByExample.HomogeneousSigma.erdos_power_fixed ℕ
  not-pseudocompact: TopologyByExample.HomogeneousSigma.erdos_not_pseudocompact
  continuum: TopologyByExample.HomogeneousSigma.small_factor
example: 'the complete Erdős dispersion space, with $I=\mathbb R$'
example_name: 'the homogeneous $\Sigma$-product of the complete Erdős dispersion space'
construction: base
lean:
  module: TopologyByExample.Spaces.HomogeneousSigmaExamples
forms:
  subject: 'a homogeneous $\Sigma$-product with fixed points and an unbounded real function'
---
## Definition

Take the [homogeneous $\Sigma$-product](../../families/homogeneous-sigma-products/index.md)
$S(X,I)$ with a connected, totally path disconnected, separable
metrizable factor $X$ that is not pseudocompact. Require that
$X^{\mathbb N}$ have the fixed-point property and that
$\max\{|X|,|I|\}=\mathfrak c$.

For example, take $I=\mathbb R$ and let $X$ be the
[complete Erdős dispersion space](../complete-erdos-dispersion-space/index.md).
It is connected and [totally path disconnected](../../theorems/t1-dispersion-point-implies-totally-path-disconnected.md)
because it has a dispersion point. It is
[not even $\sigma$-compact](../complete-erdos-dispersion-space/sigma-compact.md).
Pseudocompactness would imply
[compactness](../../theorems/completely-regular-pseudocompact-metacompact-implies-compact.md)
since metric spaces are completely regular and
[paracompact](../../theorems/metrizable-implies-paracompact.md).
All its [powers have the fixed-point property](../../theorems/complete-erdos-dispersion-powers-fixed.md).

## Description

Every continuous self-map has a
[fixed point](../../families/homogeneous-sigma-products/values/fixed-points.md),
although the space is
[homogeneous](../../families/homogeneous-sigma-products/values/homogeneous.md)
and [not pseudocompact](../../families/homogeneous-sigma-products/values/not-pseudocompact.md).
It is [normal](../../families/homogeneous-sigma-products/values/normal.md)
and [connected](../../families/homogeneous-sigma-products/values/connected.md),
but every [path is constant](../../families/homogeneous-sigma-products/values/pathless.md).
