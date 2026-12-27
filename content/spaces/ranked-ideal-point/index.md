---
name: 'The one-point space of the ranked support ideal'
aliases: ['Ranked ideal point']
family: ideal-point-spaces
hypothesis: [ranked]
witness:
  D: 'TopologyByExample.IdealPoint.Ranked.Index'
  I: 'TopologyByExample.IdealPoint.Ranked.family'
witness_proofs:
  ranked: 'TopologyByExample.IdealPoint.System.Relabel.refl _'
example: 'the space obtained by adjoining a point to the admitted labels of the ranked support ideal'
example_name: 'the one-point space of the ranked support ideal'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.IdealPointStudy
forms:
  subject: 'the one-point space of the ranked support ideal'
---
## Definition

Take the admitted labels $D$ of the
[ranked support ideal](../ranked-ideal/index.md).
For the [ideal point construction](../../families/ideal-point-spaces/index.md),
let a subset of $D$ be small if it is contained in an admitted
support. Thus $D$ is discrete, and the neighbourhoods of the added point $p$
are the sets containing $p$ that omit just such sets.

## Description

The [space of characteristic functions](../../families/ideal-point-spaces/results/ranked-ideal.md)
is Lindelöf. Consequently the point $p$ has
[countable tightness](../../families/ideal-point-spaces/values/countable-tightness.md).
A [sequence of distinct labels](../../families/ideal-point-spaces/results/marks.md)
converges to $p$, yet a [countable array](../../families/ideal-point-spaces/results/array.md)
witnesses failure both of the [Fréchet–Urysohn property](../../families/ideal-point-spaces/values/ranked-not-frechet.md)
and of [countable fan tightness](../../families/ideal-point-spaces/values/ranked-no-fan.md).
