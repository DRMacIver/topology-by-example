---
name: 'Homogeneous $\Sigma$-products of separable compact spaces containing $\beta\mathbb N$'
aliases: ['Homogeneous $\Sigma$-product of $\beta\mathbb N$']
family: homogeneous-sigma-products
hypothesis: [compact, hausdorff, completely-regular, separable, totally-disconnected, contains-beta, not-sequentially-compact, power-size]
hypothesis_phrase: '$X$ is separable compact Hausdorff, totally disconnected and contains a copy of $\beta\mathbb N$, and the maximum of $|X|$ and $|I|$ is $2^{\mathfrak c}$'
order: 4
witness:
  X: 'Ultrafilter ℕ'
  I: ℝ
witness_proofs:
  separable: TopologyByExample.StoneCechNaturals.separableSpace
  contains-beta: TopologyByExample.HomogeneousSigma.beta_contains
  not-sequentially-compact: TopologyByExample.StoneCechNaturals.not_seqCompactSpace
  power-size: TopologyByExample.HomogeneousSigma.beta_size
example: '$\beta\mathbb N$, with $I=\mathbb R$'
example_name: 'the homogeneous $\Sigma$-product of $\beta\mathbb N$'
construction: base
lean:
  module: TopologyByExample.Spaces.HomogeneousSigmaExamples
forms:
  subject: 'a homogeneous $\Sigma$-product of a separable totally disconnected compact Hausdorff factor containing $\beta\mathbb N$'
---
## Definition

Take the [homogeneous $\Sigma$-product](../../families/homogeneous-sigma-products/index.md)
$S(X,I)$ for a separable totally disconnected compact Hausdorff
space $X$ containing a copy of $\beta\mathbb N$. Require that
$\max\{|X|,|I|\}=2^{\mathfrak c}$. The copy is closed by compactness,
so $X$ cannot be sequentially compact since
[$\beta\mathbb N$ is not](../stone-cech-naturals/sequentially-compact.md).

For example, take $I=\mathbb R$ and $X$ equal to the
[Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md).
It is [separable](../stone-cech-naturals/separable.md) and has
[cardinality $2^{\mathfrak c}$](../stone-cech-naturals/cardinality-2-to-c.md).

## Description

This is a [totally disconnected](../../families/homogeneous-sigma-products/values/totally-disconnected.md)
[homogeneous space](../../families/homogeneous-sigma-products/values/homogeneous.md)
[containing a copy of $\beta\mathbb N$](../../families/homogeneous-sigma-products/values/contains-beta.md).
It is [$\omega$-bounded](../../families/homogeneous-sigma-products/values/omega-bounded.md)
but [not sequentially compact](../../families/homogeneous-sigma-products/values/not-sequentially-compact.md).
It satisfies the [countable chain condition](../../families/homogeneous-sigma-products/values/ccc.md)
despite being [nonseparable](../../families/homogeneous-sigma-products/values/not-separable.md).
