---
name: Compact connected one-dimensional CW-complexes have torsion-free fundamental group
kind: implication
hypotheses:
- cw-complex
- connected
- compact
- dim-at-most-one
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup
---
## Statement

Every [compact](../properties/compact.md) [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) of [covering dimension at most one](../properties/dim-at-most-one.md) has a [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

If the space is empty the statement holds vacuously. Otherwise it is a nonempty finite connected multigraph, hence homotopy equivalent to a finite bouquet of circles $\bigvee_{k=1}^r S^1$ obtained by collapsing a spanning tree. Its fundamental group is therefore free of finite rank, and in particular torsion-free. $\blacksquare$
