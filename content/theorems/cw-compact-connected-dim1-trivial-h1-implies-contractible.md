---
name: Compact connected one-dimensional CW-complexes with trivial first homology are contractible
kind: implication
hypotheses:
- cw-complex
- connected
- compact
- dim-at-most-one
- trivial-first-homology
- ~subsingleton
conclusion: contractible
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_trivialH1_contractible
---
## Statement

Every non-subsingleton [compact](../properties/compact.md) [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) of [covering dimension at most one](../properties/dim-at-most-one.md) with [trivial first homology](../properties/trivial-first-homology.md) is [contractible](../properties/contractible.md).

## Proof

A nonempty finite connected $1$-dimensional CW-complex is homotopy equivalent to a finite bouquet of $r$ circles $\bigvee_{k=1}^r S^1$. If $r \ge 1$, the bouquet retracts onto a circle, so its first integral homology $H_1 \cong \mathbb{Z}^r$ is nontrivial. Thus trivial first homology forces $r = 0$, so the space is homotopy equivalent to a point and therefore contractible. $\blacksquare$
