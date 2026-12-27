---
name: 'The D-property and disjoint open refinements'
order: 10
status: lean
lean: TopologyByExample.OrdinalTail.cover_profile
---
## Statement

The D-property and ultraparacompactness of $G$ are both
equivalent to $\operatorname{cf} I\le\aleph_1$.

## Proof

*From the cofinality bound to both covering properties.* In this
case at most $\aleph_1$ [Lindelöf levels](levels.md) cover $G$.
The [Lindelöf subspace criterion](../../../theorems/p-space-lindelof-layers-d.md)
gives the D-property.

Refine an open cover by clopen basic sets and apply the
[degree bound](degree.md) to get a subcover of size at most
$\aleph_1$. Enumerate it in order type at most $\omega_1$.
From each member subtract the union of its predecessors.
Since that union is a countable union of clopen sets in a
[P-space](../values/p-space.md), it is clopen. This gives a
disjoint open refinement.

*From either covering property to the cofinality bound.* For
$\operatorname{cf} I>\aleph_1$ both closed discrete sets and
locally finite families of nonempty open sets are
[countable](extent.md). Given an open cover, assign to each
point a member containing it. The D-property would give a
countable subcover by the sets assigned to a closed discrete
kernel. A disjoint open cover is locally finite, so a disjoint
open refinement would also give a countable subcover. Both
conclusions contradict [failure of Lindelöfness](covers.md). $\blacksquare$
