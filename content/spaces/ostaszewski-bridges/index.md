---
name: Ostaszewski’s space with two circles
aliases: []
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HalfLineBridges.Example.Space required_pos_diamond
  module: TopologyByExample.Spaces.OstaszewskiBridges.ExampleDimension
forms:
  subject: Ostaszewski’s space with two circles
---
## Definition

Assume [diamond](../../axioms/diamond.md). Take
[Ostaszewski’s space](../ostaszewski-space/index.md) $O$ and choose a
[base of compact open sets built from disjoint tails](../../theorems/locally-countable-disjoint-tail-basis.md).
Use $O$ as the set of centres in the
[two-circle construction](../../theorems/two-circle-real-charts.md).

In detail, the complement of $O$ consists of circles $A$ and $B$
identified along disjoint open intervals. On $A$ give each isolated
centre two intervals, one for approaching it from the left and one
from the right. On $B$ give each ordered pair of isolated centres
a junction between the right interval of the first and the left
interval of the second. The halves of a neighbourhood of the junction
are identified with open intervals in the respective sides on $A$.

At a nonisolated centre the basic neighbourhoods in $O$ consist of
the centre and tails of a sequence of disjoint earlier basic sets.
Take a real chart through this centre by approaching along the even
terms on one side and the odd terms on the other. For each term use
the curve already chosen for that basic set. Consecutive curves are
joined through the corresponding junction on $B$. The circle charts
and these real charts give the topology.

## Description

The space is [connected](connected.md) and
[locally 1-Euclidean](locally-one-euclidean.md), with
[no cut point](has-cut-point.md). Its two open circles together form
a [dense compact complement](results/centres.md) of the closed copy
of $O$. In particular the space is [not Hausdorff](t2.md).

It is [countably compact](countably-compact.md) and hence
[countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md).
Its [hereditary separability](hereditarily-separable.md) gives
[countable spread](../../theorems/hereditarily-separable-implies-countable-spread.md).
Yet it is [not Lindelöf](lindelof.md). It therefore fails
[submetacompactness](../../theorems/countable-spread-submetacompact-implies-lindelof.md)
and hence [subparacompactness](../../theorems/subparacompact-implies-submetacompact.md).
