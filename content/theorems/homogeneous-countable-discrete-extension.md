---
name: 'Extending arbitrary bijections of closed discrete sets'
kind: general
concerns:
  properties: [countable, homogeneous, zero-dimensional, t1, has-isolated-point, nodec]
status: lean
lean: TopologyByExample.ShiftOrbit.Patches.extend_marked
---
## Statement

In a countable, crowded,
[zero-dimensional](../properties/zero-dimensional.md)
[homogeneous](../properties/homogeneous.md)
[$T_1$](../properties/t1.md) space every bijection between closed
discrete subspaces extends to an autohomeomorphism. In particular
every bijection between two finite sets extends. If the space is
[nodec](../properties/nodec.md), any two discrete subspaces are
allowed.

## Proof

The empty space is immediate. In the nonempty case take both open
sets in the [matching theorem](matching-countable-open-subsets.md)
to be the whole space. Finite sets in a $T_1$ space are closed
discrete.

In a crowded $T_1$ space every discrete set $D$ is nowhere dense.
Indeed, if $D$ were dense on a nonempty open set, isolate a point
of $D$ there by an open neighbourhood. Removing the point would
leave a nonempty open set missing $D$. The nodec hypothesis
therefore makes every discrete set closed. $\blacksquare$
