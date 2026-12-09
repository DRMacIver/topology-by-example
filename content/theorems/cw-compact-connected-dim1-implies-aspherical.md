---
name: Compact connected one-dimensional CW-complexes are aspherical
kind: implication
hypotheses:
- cw-complex
- connected
- compact
- dim-at-most-one
conclusion: aspherical
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_aspherical
---
## Statement

Every [compact](../properties/compact.md) [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) of [covering dimension at most one](../properties/dim-at-most-one.md) is [aspherical](../properties/aspherical.md).

## Proof

If the space is empty the statement holds vacuously. Otherwise it is a nonempty finite connected $1$-dimensional CW-complex (a finite connected multigraph). Iteratively contracting edges joining distinct vertices yields a homotopy equivalence to a finite bouquet of circles $\bigvee_{k=1}^r S^1$. Since a bouquet of circles has a contractible universal cover (a Cayley tree), all higher homotopy groups $\pi_n$ ($n \ge 2$) vanish. $\blacksquare$
