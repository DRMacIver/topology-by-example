---
name: 'Limit point compact Hausdorff nodec spaces are $\Delta$-spaces'
kind: implication
hypotheses: [t2, nodec, limit-point-compact]
conclusion: delta-set-space
status: lean
lean: TopologyByExample.NodecSpace.deltaSet_of_limitPointCompact
---
## Statement

Every [limit point compact](../properties/limit-point-compact.md)
[Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md) space
is a [$\Delta$-space](../properties/delta-set-space.md).

## Proof

There are [only finitely many nonisolated points](nodec-hausdorff-limit-point-compact-imply-finite-rank.md).
If $H_n$ decrease to the empty set, then from some index on they miss all
these points at once. Each such $H_n$ is open, being a union of open
singletons. Replace the finitely many earlier terms by the whole space.
The resulting open supersets still have empty intersection. $\blacksquare$
