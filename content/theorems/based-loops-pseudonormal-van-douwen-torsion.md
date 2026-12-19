---
name: Pseudonormality, discrete kernels and torsion via based loops
kind: implication
hypotheses: [semilocally-simply-connected, finite-dimensional, aspherical, pseudonormal, van-douwen-d-space]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoops.pseudo_dSpace
---
## Statement

Let $X$ be [semilocally simply connected](../properties/semilocally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[pseudonormal](../properties/pseudonormal.md).
If $X$ is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen,
then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

For a given $x$, assign $X$ to each point of $\overline{\{x\}}$
and $X\setminus\overline{\{x\}}$ to every other point. A closed
discrete kernel must meet $\overline{\{x\}}$ to cover $x$. Each
point of the kernel is closed in $X$, giving a closed specialisation
of $x$.

A closed singleton is countable, so pseudonormality separates it
from every closed discrete set missing it by disjoint open sets.
Apply the [based loop criterion](aspherical-based-loops-closed-specialisations.md). $\blacksquare$
