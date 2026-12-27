---
name: 'The one-point space of the nowhere dense ideal on the rationals'
aliases: ['The space $Z(\operatorname{nwd}(\mathbb Q))$']
family: ideal-point-spaces
hypothesis: [rational]
witness:
  D: 'ℚ'
  I: 'TopologyByExample.IdealPoint.rational'
witness_proofs:
  rational: 'TopologyByExample.IdealPoint.System.Relabel.refl _'
example: 'the extension of the discrete rationals by a point with nowhere dense exceptions'
example_name: 'the one-point space of the nowhere dense ideal on the rationals'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.IdealPointStudy
forms:
  subject: 'the one-point space of the nowhere dense ideal on the rationals'
references:
  - source: uzcategui-aylwin-2019-ideals
    locator: 'Section 3, p. 4'
---
## Definition

Use the [ideal point construction](../../families/ideal-point-spaces/index.md)
on $D=\mathbb Q$. A set of labels is small when its closure
in the usual rational line has empty interior. In the resulting
space every rational is isolated. A neighbourhood of the new point
may omit any ordinary nowhere dense set.

## Description

The ideal is [tall](../../families/ideal-point-spaces/results/rational-tall.md), so the space
has [only finite compact subsets](../../families/ideal-point-spaces/values/anticompact.md).
It has the [Pytkeev property](../../families/ideal-point-spaces/values/pytkeev.md)
and [fails countable fan tightness](../../families/ideal-point-spaces/values/rational-no-fan.md).
The two proofs use ordinary open intervals in different ways.
A countable base supplies infinite refinements, while a decreasing
sequence of punctured intervals defeats every sequence of finite choices.
