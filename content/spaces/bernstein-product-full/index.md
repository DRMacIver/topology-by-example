---
name: 'A product of $2^{\mathfrak c}$ incomparable Bernstein groups'
family: incomparable-bernstein-products
hypothesis: [full]
order: 2
witness:
  A: '(Set.univ : Set TopologyByExample.BernsteinCross.Index)'
witness_proofs:
  full: 'TopologyByExample.BernsteinCross.full_card'
example: 'the product indexed by all subsets of the line'
construction: base
lean:
  module: TopologyByExample.Spaces.BernsteinProductStudy
forms:
  subject: 'a product of $2^{\mathfrak c}$ incomparable Bernstein groups'
---
## Definition

Take a [product of incomparable Bernstein groups](../../families/incomparable-bernstein-products/index.md)
with $2^{\mathfrak c}$ factors.
For example, use the product indexed by all subsets of the line.

## Description

This [connected](../../families/incomparable-bernstein-products/values/connected.md)
group has [no $G_\delta$ points](../../families/incomparable-bernstein-products/results/singletons.md).
It is [nonseparable](../../families/incomparable-bernstein-products/values/not-separable.md).
Thus the condition that every two countable dense sets can be matched
by a homeomorphism holds vacuously.
