---
name: Sequential spaces with unique sequential limits have closed retracts
kind: implication
hypotheses: [sequential, unique-sequential-limits]
conclusion: closed-retracts
status: lean
lean: TopologyByExample.sequential_us_closedRetracts
---
## Statement

Every [sequential](../properties/sequential.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md) has
[closed retracts](../properties/closed-retracts.md).

## Proof

If $x_n \to x$ and each $x_n$ belongs to a retract $A$, a retraction $r$
onto $A$ gives $x_n = r(x_n) \to r(x)$. Uniqueness of limits gives
$x = r(x) \in A$, so $A$ is sequentially closed and hence closed. $\blacksquare$
