---
name: Wedge of two cocountable lines
construction:
  operator: wedge
  args: [cocountable-reals, cocountable-reals]
lean:
  type: TopologyByExample.ClosedPointWedge (TopologyByExample.CocountableTopology ℝ) (TopologyByExample.CocountableTopology ℝ)
  module: TopologyByExample.Operators.ConsolidatedPart03
forms:
  subject: the wedge of two cocountable lines
---
## Definition

Give two copies of $\mathbb R$ the
[cocountable topology](../cocountable-reals/index.md).
Form their [closed-point wedge](../../operators/wedge.md) by identifying
one point of each copy to a single point $g$. A set is open exactly when its
intersection with each copy is either empty or has countable complement
in that copy.

## Description

In each copy [any two nonempty open sets meet](../../families/cocountable-topology/values/hyperconnected.md),
so every open subspace of that copy is connected. Away from $g$ a point
has a neighbourhood basis of open sets lying in its own copy. Every open
neighbourhood of $g$ is the union of two connected open subspaces of the
respective copies meeting at $g$. Thus the wedge is
[connected](../../theorems/wedge-connected.md) and
[locally connected](../../theorems/wedge-locally-connected.md).
Removing $g$ leaves two disjoint nonempty open sets, so the wedge is
[not hyperconnected](../../theorems/wedge-not-hyperconnected.md).
It is therefore [not extremally disconnected](../../theorems/extremally-disconnected-connected-implies-hyperconnected.md).

Both copies have [only finite compact subsets](../../families/cocountable-topology/results/compact-iff-finite.md).
The wedge is consequently [anticompact](../../theorems/wedge-anticompact.md)
and is also [T₁](../../theorems/wedge-t1.md). In particular,
[every convergent sequence is eventually constant](../../theorems/anticompact-t1-implies-sequentially-discrete.md).
