---
name: Products of incomparable Bernstein groups
aliases: []
parameters: 'a collection $A\subseteq\mathcal P(\mathbb R)$'
conditions:
  - id: one
    statement: '$A$ is nonempty'
    lean: 'Nonempty ↥A'
  - id: two
    statement: '$A$ has at least two elements'
    lean: 'Nontrivial ↥A'
    implies: [one]
  - id: uncountable
    statement: '$A$ is uncountable'
    lean: 'Uncountable ↥A'
    implies: [two]
  - id: small
    statement: '$|A|\le\mathfrak c$'
    lean: 'Cardinal.mk ↥A ≤ Cardinal.continuum'
  - id: continuum
    statement: '$|A|=\mathfrak c$'
    lean: 'Cardinal.mk ↥A = Cardinal.continuum'
    implies: [uncountable, small]
    implies_proof: 'by first | exact TopologyByExample.BernsteinCross.uncountable_of_small A h_continuum | exact h_continuum.le'
  - id: large
    statement: '$\mathfrak c<|A|$'
    lean: 'Cardinal.continuum < Cardinal.mk ↥A'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.BernsteinCross.uncountable_of_large A h_large'
  - id: full
    statement: '$|A|=2^{\mathfrak c}$'
    lean: 'Cardinal.mk ↥A = 2 ^ Cardinal.continuum'
    implies: [large]
    implies_proof: 'TopologyByExample.BernsteinCross.full_above A h_full'
lean:
  binders: '(A : Set TopologyByExample.BernsteinCross.Index)'
  space: 'TopologyByExample.BernsteinCross.Product A'
  module: TopologyByExample.Spaces.BernsteinProductStudy
forms:
  subject: a product of incomparable Bernstein groups
---
## Definition

Let $V=\mathbb R^2$. Fix [a system](results/existence.md) of pairwise
incomparable rational vector subspaces $G_i\subseteq V$ indexed by
$i\subseteq\mathbb R$. They split the
[eligible closed relations](../bernstein-colors/index.md) simultaneously.
For each such relation $R\subseteq V^2$ there is a common witness $(x,y)\in R$
with $x$ in every $G_i$ and $y$ in none of them.
Give each $G_i$ the subspace topology.

For $A\subseteq\mathcal P(\mathbb R)$ take the product
$$
X_A=\prod_{i\in A}G_i.
$$

## Description

Each $G_i$ is a [Bernstein set](results/factors.md). The only continuous
maps between [distinct factors](results/cross.md) are constants.
Consequently every homeomorphism of $X_A$ acts
[coordinate by coordinate](results/action.md). Even for uncountable $A$
the compact-open topology gives [continuous group operations](values/compact-open-homeo-group.md).

For $|A|\ge 2$ the product [fails strong local homogeneity](values/not-strongly-locally-homogeneous.md).
For these same $A$, the product is [countable dense homogeneous](results/threshold.md) exactly when
there are too many factors for a countable set to be dense.
