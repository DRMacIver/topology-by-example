---
name: 'Compactness and finite label sets'
order: 6
status: lean
lean: TopologyByExample.MooreGraphs.Data.compact_iff
---
## Statement

The space $X(A)$ is compact if and only if $V$ is finite.

## Proof

*Sufficiency.* Finitely many labels give only finitely many
ordered pairs, each carrying finitely many edges.

*Necessity.* The vertices are [closed](vertices.md) and
[discrete](discrete-vertices.md), so a compact graph space
can have only finitely many of them. $\blacksquare$
