---
name: Pseudonormality, submetacompactness and torsion via based loops
kind: implication
hypotheses: [semilocally-simply-connected, finite-dimensional, aspherical, pseudonormal, submetacompact, t0]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoops.pseudo_submeta
---
## Statement

Let $X$ be [semilocally simply connected](../properties/semilocally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[pseudonormal](../properties/pseudonormal.md).
If $X$ is [submetacompact](../properties/submetacompact.md)
and [$T_0$](../properties/t0.md),
then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

[Singleton closures are compact](t0-submetacompact-nonempty-implies-has-closed-point.md)
by submetacompactness, so each contains a closed point by $T_0$.

A closed singleton is countable, so pseudonormality separates it
from every closed discrete set missing it by disjoint open sets.
Apply the [based loop criterion](aspherical-based-loops-closed-specialisations.md). $\blacksquare$
