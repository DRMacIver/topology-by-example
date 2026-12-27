---
name: 'A continuum of incomparable Bernstein groups'
family: incomparable-bernstein-products
hypothesis: [continuum]
order: 1
witness:
  A: 'TopologyByExample.BernsteinCross.singletons'
witness_proofs:
  continuum: 'TopologyByExample.BernsteinCross.singleton_card'
example: 'the product indexed by the singleton subsets of the line'
construction: base
lean:
  module: TopologyByExample.Spaces.BernsteinProductStudy
forms:
  subject: 'a product of continuum many incomparable Bernstein groups'
---
## Definition

Take a [product of incomparable Bernstein groups](../../families/incomparable-bernstein-products/index.md)
with continuum many factors.
For example, use the product indexed by the singleton subsets of the line.

## Description

This [connected](../../families/incomparable-bernstein-products/values/connected.md)
group has [no $G_\delta$ points](../../families/incomparable-bernstein-products/results/singletons.md).
It is [separable](../../families/incomparable-bernstein-products/values/separable.md).
Some [countable dense sets](../../families/incomparable-bernstein-products/values/not-countable-dense-homogeneous.md)
project injectively onto their images in a given factor, while others
have repeated coordinates there. No homeomorphism can interchange the two kinds.
