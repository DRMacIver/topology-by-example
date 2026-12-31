---
name: Irresolvable refinement of the rationals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IrresolvableRationals.Space
  module: TopologyByExample.Spaces.IrresolvableRationalsVolterra
forms:
  subject: the irresolvable refinement of the rationals
---
## Definition

On the rationals $\mathbb Q$ choose a refinement of the usual topology
that is [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md)
and [extremally disconnected](extremally-disconnected.md), in which
[every nonempty open set is infinite](results/infinite-open.md) and
[every dense set has dense interior](results/dense-interior.md).

One way to obtain such a refinement is to extend the algebra of
ordinary clopen sets to a [maximal Boolean algebra](../../theorems/crowded-clopen-refinement.md)
of subsets with no nonempty finite member and take this algebra as a base.

## Description

Two dense sets have intersecting interiors, so the space is
[irresolvable](resolvable.md). Yet by [countability](countable.md)
each closed discrete subset has cardinality at most that of each
nonempty open set.
