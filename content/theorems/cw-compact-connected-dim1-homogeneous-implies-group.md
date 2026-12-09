---
name: Non-subsingleton homogeneous compact connected one-dimensional CW-complexes admit a topological group structure
kind: implication
hypotheses:
- cw-complex
- connected
- compact
- dim-at-most-one
- homogeneous
- ~subsingleton
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_homogeneous_not_subsingleton_admitsGroup
---
## Statement

Every non-subsingleton [homogeneous](../properties/homogeneous.md) [compact](../properties/compact.md) [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) of [covering dimension at most one](../properties/dim-at-most-one.md) [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Because the space is a non-subsingleton finite connected multigraph, it contains an open $1$-cell whose interior points have local punctured-neighbourhood degree $2$. By homogeneity, every $0$-cell must also have degree $2$ (ruling out isolated vertices, degree-$1$ endpoints whose small punctured neighbourhoods remain connected, and vertices of degree at least $3$ whose deletion produces a local three-way split). A finite connected $2$-regular multigraph is a single cycle, hence homeomorphic to the circle $S^1$, which admits a topological group structure. $\blacksquare$
