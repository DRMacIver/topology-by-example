---
name: 'Hereditary Lindelöfness for decreasing grades'
order: 33
status: lean
lean: TopologyByExample.RankedTrace.Graded.hl
---
## Statement

Every graded trace whose grades are reverse well-ordered is
hereditarily Lindelöf.

## Proof

Given a subspace $S$ and an open cover, choose at each $x\in S$
a [graded patch](grading.md) inside its assigned member, with ordinary
part a basic cylinder. Group the points by these cylinders.
In each group keep the cover member for a point of greatest grade.
Its patch covers the entire group. Only countably many cylinders occur. $\blacksquare$
