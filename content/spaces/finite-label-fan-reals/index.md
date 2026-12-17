---
name: 'Quotient fan labelled by finite subsets of $\mathbb R$'
construction:
  operator: knaster-quotient
  args: [sigma-product-cantor-cube-reals]
lean:
  type: "TopologyByExample.KnasterQuotient.Space (TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube.SigmaProduct ℝ)"
  module: TopologyByExample.Spaces.MooreRationalFan
forms:
  subject: 'the quotient fan labelled by finite subsets of $\mathbb R$'
---
## Definition

Give the [finite subsets of $\mathbb R$](../sigma-product-cantor-cube-reals/index.md) the
topology of pointwise convergence of their characteristic functions.
Form the [Knaster–Kuratowski quotient fan](../../operators/knaster-quotient.md)
with this label space, identifying all the apexes in the product.

## Description

The quotient is [Fréchet–Urysohn](frechet-urysohn.md).
