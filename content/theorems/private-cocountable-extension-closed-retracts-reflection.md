---
name: Closed retracts pass from a private co-countable extension to both spaces
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty]
clauses:
  - [~result.closed-retracts, arg1.closed-retracts]
  - [~result.closed-retracts, arg2.closed-retracts]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.closedRetracts_right
lean_proof: >-
  ⟨TopologyByExample.PrivateCocountableExtension.closedRetracts_left,
  TopologyByExample.PrivateCocountableExtension.closedRetracts_right⟩
---
## Statement

Let $X$ be nonempty. If [every retract](../properties/closed-retracts.md) of the [private co-countable
extension](../operators/private-cocountable-extension.md) $P(X,N)$ is closed, then every retract of $X$ and every
retract of $N$ is closed.

## Proof

If $N$ is empty, then its only retract is the empty set, which is closed. Let $Z$ be $X$ or, if $N$ is nonempty, a
copy of $N$. It is a [retract](../operators/private-cocountable-extension.md) of $P(X,N)$ under a continuous map $r$.
If $A$ is a retract of $Z$ under a map $f$, then $f\circ r$ is a retraction of $P(X,N)$ onto $A$. So $A$ is closed in
$P(X,N)$ and hence in $Z$. $\blacksquare$
