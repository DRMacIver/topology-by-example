---
name: 'Well orders on countable compact Hausdorff spaces'
kind: implication
hypotheses: [compact, t2, countable]
conclusion: ordinal-space
status: lean
lean: TopologyByExample.OrdinalTopologySpace.countableCompact
cross_ids:
  pi-base: [T000758]
---
## Statement

Every countable compact Hausdorff space is homeomorphic to an ordinal with its order topology.

## Proof

The space is scattered and has a clopen base. Call a point good
if it has a clopen neighbourhood admitting a compatible well order.

Suppose $K$ is a nonempty clopen set and all its points except possibly
$p$ are good. Cover $K\setminus\{p\}$ by countably many clopen sets
missing $p$, each lying in a good neighbourhood. Subtract from each
set the union of its predecessors, giving disjoint clopen pieces.
Order the pieces in sequence, using inside each the restriction of the
well order on its good neighbourhood. Put $p$ last.

This is a well order whose strict rays are open in $K$. At a point in
a piece use the rays in that piece, which are open by restriction.
An upper ray containing $p$ contains the complement of a finite union
of pieces. Thus the order topology is coarser, and compactness of $K$
and Hausdorffness of the order topology give equality.

If any points were not good, scatteredness would give one isolated
among them. A clopen neighbourhood of this point containing no other
such point admits a compatible well order by the preceding argument,
a contradiction. Apply the argument once more to the whole space,
choosing any point as the last. The empty space already has a well order.
$\blacksquare$
