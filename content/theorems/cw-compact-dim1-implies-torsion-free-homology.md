---
name: Compact one-dimensional CW-complexes have torsion-free homology
kind: implication
hypotheses:
- cw-complex
- compact
- dim-at-most-one
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_dimAtMostOne_torsionFreeHomology
---
## Statement

Every [compact](../properties/compact.md) [CW-complex](../properties/cw-complex.md) of [covering dimension at most one](../properties/dim-at-most-one.md) has [torsion-free homology](../properties/torsion-free-homology.md).

## Proof

For any topological space, $H_0(X; \mathbb{Z})$ embeds into the free abelian group on the path components of $X$ and is therefore torsion-free. A compact CW-complex of covering dimension at most one has finitely many cells, all of dimension $0$ or $1$. Proceeding by cell-peeling induction, attaching a $0$-cell leaves $H_n$ unchanged for $n \ge 1$, while attaching a $1$-cell gives a Mayer–Vietoris sequence with intersection $U \cap V \simeq S^0$: since $H_n(S^0; \mathbb{Z}) = 0$ for $n \ge 1$ and $H_0(S^0; \mathbb{Z}) \cong \mathbb{Z}^2$ is torsion-free, $H_n$ continues to vanish for $n \ge 2$ and $H_1$ is an extension of a torsion-free submodule of $\mathbb{Z}^2$ by a torsion-free group, hence torsion-free. $\blacksquare$
