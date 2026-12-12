---
name: CW-complexes are perfectly normal
kind: implication
hypotheses: [cw-complex]
conclusion: perfectly-normal
status: lean
lean: TopologyByExample.CWComplexes.cw_perfectlyNormal
---
## Statement

Every [CW-complex](../properties/cw-complex.md) is
[perfectly normal](../properties/perfectly-normal.md).

## Proof

A CW-complex $X$ is [paracompact](cw-complex-implies-paracompact.md)
and [Hausdorff](cw-complex-implies-t2.md), hence
[normal](paracompact-t2-implies-normal.md).

Let $U$ be open in $X$. For each open cell $e$, the set $U \cap e$ is
homeomorphic to an open subset of Euclidean space, so write it as a
countable union of compact sets $K_{e,n}$. For each $n$, put
$D_n = \bigcup_e K_{e,n}$. On any open cell $e$ this union meets $e$
in exactly $K_{e,n}$, which is closed in $X$. Each closed cell is a union
of its open cell and a closed boundary contained in finitely many lower
open cells. Thus its intersection with $D_n$ is closed, by intersecting
that boundary with a finite union of the corresponding compact pieces.
The weak topology gives that $D_n$ is closed in $X$.

Now $U=\bigcup_n D_n$, so every closed set is a $G_\delta$.
$\blacksquare$
