---
name: A closed copy of the branching fan
order: 1
status: lean
lean: TopologyByExample.KannanBranches.closed_embedding
---
## Statement

The roots of the nonnegative trees together with $+\infty$ form a closed
subspace homeomorphic to the [countably branching fan](../../branch-fan/index.md).

## Proof

The identification of the fan with these points is a continuous injection
by the definition of the topology. Let $A$ be closed in the fan.
The complement of its image contains every nonroot and every negative
tree. Hence away from $+\infty$ the conditions on children, adjacent
trees and the negative end hold. If the complement contains $+\infty$,
it contains a tail of each branch by closedness of $A$, and the nonroot
condition is automatic. The injection is therefore a closed map. $\blacksquare$
