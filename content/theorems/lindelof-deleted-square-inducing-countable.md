---
name: Blowing up countably many points
kind: general
concerns: {properties: [lindelof-deleted-square, countable]}
status: lean
lean: TopologyByExample.LindelofDeletedSquare.of_inducing
---
## Statement

Suppose $f:X\to Y$ is a surjection and the open sets of $X$ are exactly
the preimages of open sets of $Y$. If only countably many fibres have
more than one point and $Y$ has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md), then so does $X$.

## Proof

By the [image criterion](lindelof-deleted-square-inducing.md) it suffices
to add countably many points to the deleted square of $Y$. A countable
set is Lindelöf and so is a union of two Lindelöf subspaces. $\blacksquare$
