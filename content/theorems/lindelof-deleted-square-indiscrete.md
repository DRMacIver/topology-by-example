---
name: A nontrivial indiscrete factor and the deleted square
kind: general
concerns: {properties: [lindelof-deleted-square, lindelof-square, indiscrete]}
status: lean
lean: TopologyByExample.LindelofDeletedSquare.prod_indiscrete
---
## Statement

If $I$ is an [indiscrete](../properties/indiscrete.md)
space with at least two points, then $X\times I$ has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md) if and only if
$X$ has a [Lindelöf square](../properties/lindelof-square.md).

## Proof

Projection onto $X$ induces the product topology because $I$ is
indiscrete. Every fibre has at least two points, so the
[image criterion](lindelof-deleted-square-inducing.md) tests
Lindelöfness of the entire square of $X$. $\blacksquare$
