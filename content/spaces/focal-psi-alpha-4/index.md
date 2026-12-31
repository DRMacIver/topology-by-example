---
name: 'Compact weakly first countable $\alpha_{4}$ space failing $\alpha_{3}$ with a focal point'
family: focal-psi-spaces
hypothesis: []
order: 4
witness:
  A: TopologyByExample.Alpha.RootedPsi.fourth
example: 'an almost disjoint family representing the point zero of the space of a labelled almost-disjoint family'
example_name: 'the focal extension representing the point zero of the space of a labelled almost-disjoint family'
construction: base
lean:
  module: TopologyByExample.Spaces.RootedPsi
forms:
  subject: 'the focal extension representing the point zero of the space of a labelled almost-disjoint family'
---
## Definition

Take the [space of a labelled almost-disjoint family](../labelled-almost-disjoint-space/index.md).
Choose an almost disjoint family of infinite subsets of $\mathbb N$
so that the five global $\alpha$-properties of its
[Ψ-space with two additional points](../../families/focal-psi-spaces/index.md)
agree with the five local $\alpha$-properties at the point zero of the given space.
The [maximal family construction](../../theorems/alpha-weak-psi-model.md)
gives such a choice. Take the resulting extension of the Ψ-space.

## Description

This space has [$\alpha_{4}$](alpha-4.md) and
[fails $\alpha_{3}$](alpha-3.md). It has
[weak first countability](../../families/focal-psi-spaces/values/weakly-first-countable.md)
and the [Fréchet–Urysohn property](../../families/focal-psi-spaces/values/frechet-urysohn.md)
along with [coherence](../../families/focal-psi-spaces/values/coherent.md)
and a [focal point](../../families/focal-psi-spaces/values/has-focal-point.md),
so it is [compact](../../theorems/has-focal-point-implies-compact.md).
