---
name: Closed retracts pass from a co-countable extension to the copies
kind: transfer
operator: cocountable-extension
conditions: [arg2.nonempty]
clauses:
  - [~result.closed-retracts, arg2.closed-retracts]
status: lean
lean: TopologyByExample.ClosedRetracts.of_retract
lean_proof: >-
  fun h ↦ TopologyByExample.ClosedRetracts.of_retract h (TopologyByExample.CocountableExtension.continuous_copy (X := X) (none, Classical.arbitrary _)) (TopologyByExample.CocountableExtension.continuous_toCopy _ (Classical.arbitrary Y)) (TopologyByExample.CocountableExtension.toCopy_copy _ _)
---
## Statement

Let $N$ be nonempty. If [every retract](../properties/closed-retracts.md) of the
[co-countable extension](../operators/cocountable-extension.md) $C(X,N)$ is closed, then every retract of $N$ is closed.

## Proof

Fix a copy of $N$. It is a retract of $C(X,N)$ under a continuous map $r$. If $A$ is a retract of the copy under a map
$f$, then $f\circ r$ is a retraction of $C(X,N)$ onto $A$. So $A$ is closed in $C(X,N)$ and hence in the copy.
$\blacksquare$
