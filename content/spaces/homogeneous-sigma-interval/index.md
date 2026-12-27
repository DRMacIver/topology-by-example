---
name: 'Homogeneous $\Sigma$-products of compact metric factors with pointed contractions and fixed points'
aliases: ['Homogeneous $\Sigma$-product of the unit interval']
family: homogeneous-sigma-products
hypothesis: [compact, metrizable, second-countable, game, sequentially-compact, pointed, power-fixed, continuum]
hypothesis_phrase: '$X$ is compact metrizable and admits all pointed contractions, $X^{\mathbb N}$ has the fixed-point property and the maximum of $|X|$ and $|I|$ is $\mathfrak c$'
order: 2
witness:
  X: unitInterval
  I: ℝ
witness_proofs:
  game: TopologyByExample.WSpace.of_first
  pointed: TopologyByExample.HomogeneousSigma.interval_pointed
  power-fixed: TopologyByExample.fixedPoint_cube ℕ
  continuum: TopologyByExample.HomogeneousSigma.small_factor
example: 'the unit interval, with $I=\mathbb R$'
example_name: 'the homogeneous $\Sigma$-product of the unit interval'
construction: base
lean:
  module: TopologyByExample.Spaces.HomogeneousSigmaExamples
forms:
  subject: 'a homogeneous $\Sigma$-product of a compact metric factor with pointed contractions and fixed points on its countable power'
---
## Definition

Take the [homogeneous $\Sigma$-product](../../families/homogeneous-sigma-products/index.md)
$S(X,I)$ for compact metrizable $X$ admitting a pointed contraction
to each point. Require that $X^{\mathbb N}$ have the fixed-point
property and $\max\{|X|,|I|\}=\mathfrak c$.

For example, use the [unit interval](../unit-interval/index.md)
and $I=\mathbb R$. Straight-line contractions
[fix their target](../unit-interval/pointed-contractions.md).
The countable power is the Hilbert cube, which has the
[fixed-point property](../hilbert-cube/fixed-point-property.md).

## Description

The space admits [pointed contractions](../../families/homogeneous-sigma-products/values/pointed.md)
to every point and has the
[fixed-point property](../../families/homogeneous-sigma-products/values/fixed-points.md).
It is [$\omega$-bounded](../../families/homogeneous-sigma-products/values/omega-bounded.md)
and [sequentially compact](../../families/homogeneous-sigma-products/values/sequentially-compact.md),
yet [nowhere locally compact](../../families/homogeneous-sigma-products/values/nowhere-locally-compact.md).
