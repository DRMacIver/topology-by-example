---
name: Infinitely many assigned cylinders have a common point
status: lean
lean: TopologyByExample.BingExampleG.infinite_cylinders
---
## Statement

Assign to each principal point $x_r$ a finite-coordinate cylinder $C_r$
containing it. Some point of the full space belongs to infinitely many of
the cylinders $C_r$.

## Proof

Group the real labels by the number of coordinates used in their cylinders.
At least one group is infinite, since a countable union of finite sets is
countable. Apply the theorem on
[bounded finite binary specifications](../../../theorems/infinite-compatible-binary-specifications.md)
to that group. $\blacksquare$
