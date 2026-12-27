---
name: 'Compact connected subspaces'
order: 24
status: lean
lean: TopologyByExample.RankedTrace.compact_component
when: [continuous, noncompact]
---
## Statement

Every compact connected subspace of $L(r)$ has at most one point.

## Proof

Its image under the identity to the ordinary line is an interval.
A nondegenerate interval contains a [whole copy](interval.md)
of the trace. This copy is [closed and homeomorphic to $X$](embedding.md),
so it cannot be contained in a compact subspace. $\blacksquare$
