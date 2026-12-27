---
name: 'Homotopy types among locally connected Julia sets'
status: lean
lean: TopologyByExample.homotopyEquiv_juliaSet_iff
order: 30
when: [locally-connected]
---
## Statement

Let $J_c$ and $J_d$ both be locally connected. They have the same
homotopy type if and only if they are homeomorphic or both dendrites.

## Proof

A dendrite is [contractible](../../../theorems/no-circle-contraction.md).
A locally connected Julia set with nonempty filled interior contains a
circle, by the [Jordan domain theorem](../../../theorems/full-interior-jordan-domains.md).
This circle is a [retract](../../../theorems/circle-extension-dimension-one.md)
since the Julia set is metrizable of [dimension at most one](../values/dim-at-most-one.md).
A circle is [noncontractible](../../../spaces/circle/contractible.md).
So the contractible cases are [precisely the dendrites](dendrite.md).
They all have the homotopy type of a point.

Suppose now that our two Julia sets are homotopy equivalent and neither
is contractible. If either fails to be semilocally simply connected,
the two are [homeomorphic](homotopy-equivalences.md). Otherwise both
filled interiors are connected, since [disconnected interior precludes
semilocal simple connectivity](../values/semilocally-simply-connected.md).
Both are nonempty by the first paragraph. Hence both Julia sets are
[Jordan curves](circle.md), so again homeomorphic. The converse follows
since homeomorphisms are homotopy equivalences. $\blacksquare$
