---
name: 'Nodec spaces with unique sequential limits are well-filtered'
kind: implication
hypotheses: [unique-sequential-limits, nodec]
conclusion: well-filtered
status: lean
lean: TopologyByExample.NodecSpace.wellFiltered_of_unique
---
## Statement

Every [nodec](../properties/nodec.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [well-filtered](../properties/well-filtered.md).

## Proof

Let $\mathcal K$ be a filtered family of compact saturated sets
whose intersection is contained in an open set $U$. Any finite set
outside $U$ is disjoint from some member of $\mathcal K$, by taking
a common refinement of members missing the individual points.

Choose $K\in\mathcal K$. The set $K\setminus U$ contains
[only finitely many nonisolated points](nodec-unique-sequential-limits-compact-nonisolated.md)
of the space. Find a member missing them, then refine it together with
$K$ to obtain $L\in\mathcal K$. Now $L\setminus U$ is compact and
discrete, hence finite. A common refinement of $L$ and a member missing
$L\setminus U$ is contained in $U$. $\blacksquare$
