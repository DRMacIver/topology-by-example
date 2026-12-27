---
name: 'Every submaximal space is well-filtered'
kind: implication
hypotheses: [submaximal]
conclusion: well-filtered
status: lean
lean: TopologyByExample.SubmaximalSpace.wellFiltered
---
## Statement

Every [submaximal](../properties/submaximal.md) space is
[well-filtered](../properties/well-filtered.md).

## Proof

Let $\mathcal K$ be a nonempty filtered family of compact saturated
sets whose intersection lies in an open set $U$. For any finite set
$F$ outside $U$, some member of $\mathcal K$ misses $F$. Indeed, for
each point of $F$ take a member missing it, then take a common refinement.

Fix $K\in\mathcal K$. The set $K\setminus U$ contains only
[finitely many nonisolated points](submaximal-compact-nonisolated.md)
of the space. Choose a member missing them and refine it together with
$K$ to $L\in\mathcal K$. Now $L\setminus U$ is compact and consists
of isolated points, so it is finite. Choose a member missing those
points and refine it together with $L$. This gives a member contained
in $U$. $\blacksquare$
