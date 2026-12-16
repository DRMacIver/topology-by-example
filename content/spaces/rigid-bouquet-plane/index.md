---
name: Rigid extension of the figure-eight and projective plane
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidBouquetPlane.Space
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle08
forms:
  subject: the rigid extension of the figure-eight and projective plane
---
## Definition

Let $X$ be the disjoint sum of the [figure-eight](../figure-eight/index.md)
and the [real projective plane](../real-projective-plane/index.md).
Each is a nonempty separable Hausdorff space. Apply the
[rigid extension construction](../../theorems/rigid-retraction.md)
to $X$. Thus for a fixed sequence $(d_n)$ with dense range in $X$,
we attach a chain of $n+1$ points to $d_n$ for each $n\geq 0$.
The open sets have open trace on $X$, meet each chain in a final segment
(possibly empty), and contain the entire chain at $d_n$ whenever
they contain $d_n$.

## Description

The extension is [rigid](rigid.md). Collapsing the chains back to their
attachment points retains enough of the two summands to give a
[nonabelian fundamental group](abelian-fundamental-group.md) at one
basepoint and [torsion in the fundamental group](torsion-free-fundamental-group.md)
at another. The extension is also [not aspherical](aspherical.md).
