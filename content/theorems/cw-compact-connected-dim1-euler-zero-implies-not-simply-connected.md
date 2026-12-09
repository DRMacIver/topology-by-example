---
name: Compact connected one-dimensional CW-complexes with vanishing Euler characteristic are not simply connected
kind: implication
hypotheses:
- cw-complex
- connected
- compact
- dim-at-most-one
- euler-characteristic-zero
conclusion: ~simply-connected
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_eulerZero_not_simplyConnected
---
## Statement

No [compact](../properties/compact.md) [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) of [covering dimension at most one](../properties/dim-at-most-one.md) with [vanishing Euler characteristic](../properties/euler-characteristic-zero.md) is [simply connected](../properties/simply-connected.md).

## Proof

The empty space is not simply connected. A nonempty compact connected $1$-dimensional CW-complex is homotopy equivalent to a finite bouquet of $r$ circles, which has Euler characteristic $1 - r$. Thus $\chi = 0$ forces $r = 1$, so the space is homotopy equivalent to $S^1$ with fundamental group $\mathbb{Z} \ne 0$, and is not simply connected. $\blacksquare$
