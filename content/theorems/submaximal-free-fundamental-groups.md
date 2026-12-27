---
name: 'Free fundamental groups of submaximal spaces'
kind: general
concerns:
  properties: [submaximal, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.SubmaximalSpace.free_fundamentalGroup
---
## Statement

Each fundamental group of a [submaximal](../properties/submaximal.md)
space is free.

## Proof

Order $X$ by $x\le y$ if $x\in\overline{\{y\}}$.
Every singleton is [open or closed](submaximal-implies-t-half.md).
Thus this is a partial order, and each point is maximal or minimal.

Give $X$ the finer topology of all upper sets. This keeps exactly
the same paths and path homotopies. Indeed, both the interval and
the square are compact and locally connected, so the
[inverse images of principal upper sets](submaximal-cone-preimages.md)
under any such map are open. Every upper set is a union of
principal upper sets.

The fundamental groups therefore agree with those in the upper
set topology, which are [free](upper-set-height-one-free-fundamental-groups.md). $\blacksquare$
