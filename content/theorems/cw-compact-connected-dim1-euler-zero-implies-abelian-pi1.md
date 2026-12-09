---
name: Compact connected one-dimensional CW-complexes with vanishing Euler characteristic have abelian fundamental group
kind: implication
hypotheses:
- cw-complex
- connected
- compact
- dim-at-most-one
- euler-characteristic-zero
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_eulerZero_abelianPi1
---
## Statement

Every [compact](../properties/compact.md) [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) of [covering dimension at most one](../properties/dim-at-most-one.md) with [vanishing Euler characteristic](../properties/euler-characteristic-zero.md) has an [abelian fundamental group](../properties/abelian-fundamental-group.md).

## Proof

If the space is empty the statement holds vacuously. Otherwise it is homotopy equivalent to a finite bouquet of $r$ circles, whose rational Betti numbers are $\beta_0 = 1$, $\beta_1 = r$, and $\beta_n = 0$ for $n \ge 2$. Vanishing Euler characteristic $1 - r = 0$ forces $r = 1$, so the space is homotopy equivalent to the circle $S^1$ and its fundamental group is isomorphic to $\mathbb{Z}$, which is abelian. $\blacksquare$
