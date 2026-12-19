---
name: Collectionwise Hausdorffness, discrete kernels and torsion via based loops
kind: implication
hypotheses: [semilocally-simply-connected, finite-dimensional, aspherical, collectionwise-hausdorff, van-douwen-d-space]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoops.cwh_dSpace
---
## Statement

Let $X$ be [semilocally simply connected](../properties/semilocally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
If $X$ is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen,
then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

For a given $x$, assign $X$ to each point of $\overline{\{x\}}$
and $X\setminus\overline{\{x\}}$ to every other point. A closed
discrete kernel must meet $\overline{\{x\}}$ to cover $x$. Each
point of the kernel is closed in $X$, giving a closed specialisation
of $x$.

Adjoin a closed point to a closed discrete set missing it. The
union is closed discrete. Expand its points to pairwise disjoint
open sets and take the union of the opens belonging to the original
set to separate it from the added point.
Apply the [based loop criterion](aspherical-based-loops-closed-specialisations.md). $\blacksquare$
