---
name: Non-subsingleton homogeneous compact connected one-dimensional CW-complexes have vanishing Euler characteristic
kind: implication
hypotheses:
- cw-complex
- connected
- compact
- dim-at-most-one
- homogeneous
- ~subsingleton
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_homogeneous_not_subsingleton_eulerZero
---
## Statement

Every non-subsingleton [homogeneous](../properties/homogeneous.md) [compact](../properties/compact.md) [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) of [covering dimension at most one](../properties/dim-at-most-one.md) has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

A non-subsingleton homogeneous compact connected $1$-dimensional CW-complex is a finite connected $2$-regular multigraph, hence homeomorphic to the circle $S^1$, whose Euler characteristic is $\chi(S^1) = 1 - 1 = 0$. $\blacksquare$
