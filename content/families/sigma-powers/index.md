---
name: '$\Sigma$-powers of compact metrizable groups'
aliases: ['$\Sigma$-products of copies of a compact metrizable group']
parameters: a set $I$ and a nontrivial compact metrizable group $M$
conditions:
  - {id: uncountable, statement: '$I$ is uncountable', lean: Uncountable I}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
  - {id: large, statement: '$|I|>2^{\mathfrak c}$', lean: '2 ^ Cardinal.continuum < Cardinal.mk I'}
  - {id: path-connected-factor, statement: '$M$ is path connected', lean: PathConnectedSpace M}
  - {id: locally-path-connected-factor, statement: '$M$ is locally path connected', lean: LocallyPathConnectedSpace M}
  - {id: totally-disconnected-factor, statement: '$M$ is totally disconnected', lean: TotallyDisconnectedSpace M}
lean:
  binders: "(I M : Type) [Group M] [TopologicalSpace M] [IsTopologicalGroup M] [CompactSpace M] [TopologicalSpace.MetrizableSpace M] [Nontrivial M]"
  space: "↥(TopologyByExample.sigmaProduct I M)"
  module: TopologyByExample.Theorems.SigmaPowers
forms:
  subject: a $\Sigma$-power of a compact metrizable group
---
## Definition

Let $M$ be a compact metrizable group with more than one element and identity $e$. The *support* of a
function $x:I\to M$ is the set $\{i\in I:x(i)\ne e\}$. The **$\Sigma$-power** $\Sigma(I,M)$ is
the set of all functions with countable support, with the subspace topology from the product
$M^I$. A basic neighbourhood of $x$ restricts finitely many coordinates.

For a countable set $J\subseteq I$, the functions supported in $J$ form a copy of the compact
metrizable space $M^J$. Every countable subset of $\Sigma(I,M)$ lies in such a copy, since a
countable union of countable supports is countable.

## Description

Countable sets behave as in a compact metrizable space: $\Sigma(I,M)$ is
[sequentially compact](values/sequentially-compact.md) and
[Fréchet–Urysohn](values/frechet-urysohn.md). It is also [normal](values/normal.md) and satisfies the
[countable chain condition](values/countable-chain-condition.md). For uncountable $I$ it is
neither [compact](values/compact.md) nor [separable](values/separable.md).
