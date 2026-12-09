---
name: Non-subsingleton homogeneous compact connected one-dimensional CW-complexes are not simply connected
kind: implication
hypotheses:
- cw-complex
- connected
- compact
- dim-at-most-one
- homogeneous
- ~subsingleton
conclusion: ~simply-connected
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_homogeneous_not_subsingleton_not_simplyConnected
---
## Statement

No non-subsingleton [homogeneous](../properties/homogeneous.md) [compact](../properties/compact.md) [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) of [covering dimension at most one](../properties/dim-at-most-one.md) is [simply connected](../properties/simply-connected.md).

## Proof

A non-subsingleton homogeneous compact connected $1$-dimensional CW-complex is a finite connected $2$-regular multigraph, hence homeomorphic to the circle $S^1$, whose fundamental group is $\mathbb{Z} \ne 0$. $\blacksquare$
