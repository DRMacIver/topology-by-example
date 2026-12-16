---
name: Every ultrametrizable space is linearly orderable
kind: implication
hypotheses: [ultrametrizable]
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.UltraOrder.linearlyOrderable
---
## Statement

Every [ultrametrizable](../properties/ultrametrizable.md) space is
[linearly orderable](../properties/linearly-orderable.md).

## Proof

Fix a compatible ultrametric on a nonempty space $X$. We construct
successively finer partitions into open sets, starting with the
single part $X$. Mark a left and a right point of each part, distinct
unless the part is a singleton.

At step $n$, partition each part $P$ by intersecting it with open
balls of a common radius at most $1/(n+1)$, chosen small enough
to separate its marked points if they are distinct. Equal-radius
balls in an ultrametric are equal or disjoint. Call the nonempty
pieces the children of $P$.

Give the children a [discrete order with prescribed endpoints](discrete-order-prescribed-ends.md),
putting the child containing the left mark first and the child
containing the right mark last. Mark the children, preserving
the parent's left mark as the left mark of the first child and
its right mark as the right mark of the last child. These choices
are compatible because a part with only one child is a singleton.

Compare two distinct points according to the order of the children
at their first separation. They eventually separate because the
radii tend to zero. This defines a linear order. For transitivity,
if $x<y<z$, consider the earlier of the two separations. If only
one pair separates then, the remaining pair still belongs to the
same child. If both separate then, use transitivity of the order
on the children.

Each open ray is open in $X$, since the child containing a point
at its separation from the endpoint lies wholly in the ray.
Conversely each part is open in the order topology, by induction.
Its marked points are its extremes, since they always follow
the first and last children respectively. Inside an open parent
we can therefore single out a child by cutting above the right
mark of its immediate predecessor and below the left mark of
its immediate successor, omitting a cut where there is no such
neighbour. Since the parts form a base, the order topology is
the original topology. The empty space is immediate. $\blacksquare$
