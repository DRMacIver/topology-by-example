---
name: Closed retracts pass from an Alexandroff duplicate to the space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.closed-retracts, arg1.closed-retracts]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.closedRetracts_reflect
---
## Statement

If [every retract](../properties/closed-retracts.md) of the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is closed, then every retract of $X$ is closed.

## Proof

A retract $A$ of $X$ is closed. Indeed, let $f:X\to A$ be a continuous retraction and let $\pi$ be the projection onto $X$.
Then $f\circ\pi$ is a retraction of the larger space onto the copy of $A$ in it. So this copy is closed, and its trace
$A$ on $X$ is closed in $X$. $\blacksquare$
