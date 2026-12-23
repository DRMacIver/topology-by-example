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
Then $z\mapsto(f(\pi(z)),0)$ is a continuous retraction of $D(X)$ onto the copy $A\times\{0\}$ of $A$. So this copy is closed, and its trace
$A$ on $X$ is closed in $X$. $\blacksquare$
