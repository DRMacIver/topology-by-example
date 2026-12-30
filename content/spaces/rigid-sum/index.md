---
name: Rigid sum of eventual equality classes
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidTraces.Total
  module: TopologyByExample.Spaces.RigidTraces.Family
forms:
  subject: the rigid sum of eventual equality classes
---
## Definition

Partition the [rigid clopen refinement of Baire space](../rigid-traces/index.md)
into its [eventual equality classes](../rigid-countable/results/partition.md).
Two branches are in the same class when they agree from some
coordinate onward. Give each class its subspace topology and take
the topological sum of all the classes. Thus the underlying points
can still be regarded as branches, but now each class is clopen.

## Description

Each class is countable and dense in the original refinement.
Different classes have no homeomorphic nonempty open pieces, making
the sum [rigid](rigid.md). Forgetting the classes gives a
[continuous bijection](results/projection.md) onto the original
refinement. The sum is [submetrizable](submetrizable.md) and
[hereditarily paracompact](hereditarily-paracompact.md), so
[hereditarily collectionwise normal](../../theorems/hereditarily-paracompact-t2-implies-hereditarily-collectionwise-normal.md).
There are continuum many summands and the sum is
[nonseparable](separable.md).

The sum is [nodec](nodec.md),
[extremally disconnected](extremally-disconnected.md), and
[Pytkeev](../../theorems/extremally-disconnected-nodec-countable-pi-character-crowded-t1-imply-pytkeev.md)
by its [countable π-character](countable-pi-character.md). In
particular it has the [Reznichenko property](../../theorems/pytkeev-implies-reznichenko.md).
Normality and extremal disconnectedness give the
[zero-set F-space property](../../theorems/normal-f-space-implies-zero-set-f-space.md).
It has [no isolated points](has-isolated-point.md) and is [anticompact](../../theorems/nodec-hausdorff-crowded-imply-anticompact.md),
so it is [nowhere locally compact](../../theorems/crowded-anticompact-t0-nowhere-locally-compact.md).
