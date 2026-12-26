---
name: Finite unions cofinal among compact sets
status: lean
lean: TopologyByExample.ServingRationals.compact_sets
order: 2
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md), the unions of
finitely many branches and finitely many points are compact. Every compact
subset of the rational space with countable branch tests lies in such a union.

## Proof

Each branch is compact, since every neighbourhood of an upper point
contains all but finitely many points of the branch, as in the proof of
[core-compactness](../core-compact.md). This gives the first assertion
by finite unions.

Let $K$ be compact. The cover by open rays shows that $K$ has bounded
heights. If $K$ were not small, some [branch $B$ would detect it](branch-system.md).
Deleting $B$ from all rays shows that $B$ is closed, so $K\cap B=L_B$
would be compact. Yet $L_B$ is infinite and each of its points can be
retained alone in a deletion of $B$, making $L_B$ discrete.
$\blacksquare$
