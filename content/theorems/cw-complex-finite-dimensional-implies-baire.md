---
name: Finite-dimensional CW-complexes are Baire spaces
kind: implication
hypotheses: [cw-complex, finite-dimensional]
conclusion: baire
status: lean
lean: TopologyByExample.CWComplexes.cw_finiteDimensional_baire
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md) [CW-complex](../properties/cw-complex.md) is [Baire](../properties/baire.md).

## Proof

A bound on covering dimension bounds the dimensions of the cells,
since an open $n$-cell contains a copy of the closed $n$-cube,
closed in the Hausdorff complex. Given a nonempty open set $U$,
choose an open cell $e$ of largest dimension among those meeting $U$.

We claim $V=U\cap e$ is open in the complex. Every higher-dimensional
cell misses $U$ and so does its closure. Every other cell of dimension
at most that of $e$ has closure disjoint from $e$, since its boundary
image lies in lower-dimensional cells. Finally $e$ is relatively open
in its closure, as the boundary image is closed and disjoint from $e$.
Thus $V$ is relatively open on every closed cell, proving the claim.

Now $V$ is open in a compact Hausdorff closed cell and hence is Baire.
Any sequence of dense open sets of the complex restricts to dense
open sets in $V$, so their intersection meets $V$ and therefore $U$. $\blacksquare$
