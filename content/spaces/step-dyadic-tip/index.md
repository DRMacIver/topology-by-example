---
name: The dyadic double step function quotient with a cocountable point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: finite-rational-homology, status: lean, lean: TopologyByExample.DyadicTip.finiteRational}
lean:
  type: TopologyByExample.DyadicTip.Space
  module: TopologyByExample.Spaces.DyadicTip
forms:
  subject: the dyadic double step function quotient with a cocountable point
---
## Definition

Let $X$ be the [step function quotient](../step-dyadic-labels/index.md).
Adjoin a point $p$ to form $Y$. Keep the open subsets of $X$ open,
and take as the open neighbourhoods of $p$ the complements in $Y$
of countable closed subsets of $X$.

## Description

The [original space is dense](connected.md), but the new point forms
a separate [path component](aspherical.md). The extension has
[dimension at most one](dim-at-most-one.md) and
[at most two orbits](finitely-many-orbits.md) under its homeomorphisms.
Its [second homology](finitely-generated-homology.md) is not finitely
generated.
