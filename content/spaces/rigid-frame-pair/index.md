---
name: Rigid pair of frame trees
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.FramePair.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.FramePair.nontrivial}
lean:
  type: TopologyByExample.FramePair.Space
  module: TopologyByExample.Spaces.FramePair
forms:
  subject: the rigid pair of frame trees
---
## Definition

Let $T$ be the marked tree of frames used as a leaf in the
[frame attachment](../../operators/frame-attachment.md).
The **rigid pair of frame trees** is the disjoint sum
$T\sqcup\mathcal F(T)$.

## Description

The two [components](connected.md) are nondegenerate continua.
Deleting a point can leave infinitely many components in the second
summand, but every puncture of the first has finitely many components.
This prevents an interchange of the summands and gives
[rigidity](rigid.md).
