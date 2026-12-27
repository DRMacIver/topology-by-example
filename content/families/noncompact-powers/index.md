---
name: Uncountable powers of noncompact separable metrizable spaces
aliases: [Uncountable powers of the real line, Uncountable powers of the discrete naturals]
parameters: 'an uncountable set $I$ and a noncompact separable metrizable space $X$'
conditions:
  - id: first
    statement: '$|I|=\aleph_1$'
    lean: '#I = ℵ₁'
    implies: [small]
    implies_proof: 'h_first.trans_le Cardinal.aleph_one_le_continuum'
  - id: small
    statement: '$|I|\le\mathfrak c$'
    lean: '#I ≤ 𝔠'
  - id: continuum
    statement: '$|I|=\mathfrak c$'
    lean: '#I = 𝔠'
    implies: [small, wide]
    implies_proof: 'by first | exact h_continuum.le | exact h_continuum.ge'
  - id: wide
    statement: '$\mathfrak c\le |I|$'
    lean: '𝔠 ≤ #I'
  - id: large
    statement: '$|I|=2^{\mathfrak c}$'
    lean: '#I = 2 ^ 𝔠'
    implies: [wide]
    implies_proof: '(TopologyByExample.WideDiscrete.super_wide h_large).le'
  - id: zero
    statement: '$X$ is zero-dimensional'
    lean: 'ZeroDimensionalSpace X'
  - id: local
    statement: '$X$ is locally compact'
    lean: 'LocallyCompactSpace X'
  - id: standard
    statement: '$X$ is homeomorphic to $\mathbb N$, $\mathbb Q$ or $\mathbb R$'
    lean: '(TopologyByExample.WideDiscrete.Standard X)'
  - id: discrete
    statement: '$X$ is homeomorphic to the discrete naturals'
    lean: 'Nonempty (X ≃ₜ ℕ)'
    implies: [standard]
    implies_proof: 'Or.inl h_discrete'
  - id: rational
    statement: '$X$ is homeomorphic to the rationals'
    lean: 'Nonempty (X ≃ₜ ℚ)'
    implies: [standard]
    implies_proof: 'Or.inr (Or.inl h_rational)'
  - id: line
    statement: '$X$ is homeomorphic to the real line'
    lean: 'Nonempty (X ≃ₜ ℝ)'
    implies: [standard]
    implies_proof: 'Or.inr (Or.inr h_line)'
lean:
  binders: '(I X : Type) [Uncountable I] [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [SecondCountableTopology X] [Nontrivial X] [NoncompactSpace X]'
  space: 'I → X'
  module: TopologyByExample.Spaces.WideDiscreteExamples
forms:
  subject: an uncountable power of a noncompact separable metrizable space
references:
  - {source: qagt-v35n1-p1-tkachuk, locator: 'Problem 44, p. 24', note: 'The question whether the first uncountable power of the real line is a D-space.'}
---
## Definition

Let $X$ be a noncompact separable metrizable space and let $I$
be uncountable. Give $X^I$ the product topology. A basic
neighbourhood specifies open neighbourhoods of the entries at
finitely many coordinates and leaves every other entry free.

## Description

The [weight and tightness](results/local.md) of the power are $|I|$.
Its [density](../../theorems/power-density-logarithm.md) is the least
infinite $\lambda$ with $|I|\le 2^\lambda$. The
[five $\alpha$-properties](../../theorems/power-alpha-properties.md)
hold precisely when $|I|<\mathfrak b$.

The product is [realcompact](values/realcompact.md) and
[nowhere locally compact](values/nowhere-locally-compact.md).
It fails [pseudonormality](values/not-pseudonormal.md) and
[countable metacompactness](values/not-countably-metacompact.md).
For $|I|\ge\mathfrak c$ it contains
[a copy of $\beta\mathbb N$](values/contains-beta-nat.md) and
[a closed discrete set of size $\mathfrak c$](values/closed-discrete-continuum.md).
It also [fails the D-property](values/not-van-douwen-d-space.md).
In particular, under the [continuum hypothesis](../../axioms/ch.md),
[$\mathbb R^{\omega_1}$ is not a D-space](results/under-ch.md).

For every locally compact factor the power is
[strongly Choquet](values/strongly-choquet.md).
Powers of the rationals are [not Baire](values/not-baire.md).
Powers of either the rationals or the discrete naturals are
[strongly zero-dimensional](values/strongly-zero-dimensional.md).
