---
name: Rigid trace topology on eventually zero sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidTraces.Core
  module: TopologyByExample.Spaces.RigidTraces.Family
forms:
  subject: the rigid trace topology on eventually zero sequences
---
## Definition

Inside the [rigid clopen refinement of Baire space](../rigid-traces/index.md)
take the subspace
$$
C=\{x\in\mathbb N^{\mathbb N}:\exists n\ \forall k\ge n,\ x(k)=0\}.
$$
Thus for every ordinary open set $U$ of Baire space there is a
basic set $\{x\in C:U\in p_x\}$, where the point ultrafilters $p_x$
are fixed as in that construction.

Any finite initial segment extends to a point of $C$, so $C$ is
dense in the ordinary topology. It remains dense in the refinement
because every nonempty refined open set contains an ordinary open
set.

## Description

This is a [countable](countable.md) [rigid](rigid.md) Hausdorff space
with [no isolated points](has-isolated-point.md) and
[countable π-weight](countable-pi-weight.md).
It is [extremally disconnected](extremally-disconnected.md), so it is
[sequentially discrete](../../theorems/extremally-disconnected-t2-implies-sequentially-discrete.md).
It is also [nodec](nodec.md). Consequently it is
[Pytkeev](../../theorems/nodec-countable-pi-weight-crowded-t1-imply-pytkeev.md)
and [anticompact](../../theorems/nodec-hausdorff-crowded-imply-anticompact.md),
hence [nowhere locally compact](../../theorems/anticompact-t1-crowded-imply-nowhere-locally-compact.md).

Every subspace is regular and countable, hence
[normal](../../theorems/regular-lindelof-implies-normal.md).
The space is therefore completely normal Hausdorff. As it has more
than one point, rigidity precludes even homogeneity.

Even among countable dense subspaces of this one ambient space
there are [continuum many distinct local homeomorphism types](results/partition.md).
Their [topological sum](../rigid-sum/index.md) is rigid too.
