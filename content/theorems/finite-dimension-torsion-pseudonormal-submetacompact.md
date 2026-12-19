---
name: Pseudonormality and submetacompactness in the torsion criterion
kind: implication
hypotheses: [locally-path-connected, semilocally-simply-connected, finite-dimensional, aspherical, pseudonormal, t0, submetacompact]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.pseudo_submeta
---
## Statement

Let $X$ be [locally path connected](../properties/locally-path-connected.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md) and
[aspherical](../properties/aspherical.md). Suppose also that $X$ is
[pseudonormal](../properties/pseudonormal.md).
If $X$ is [$T_0$](../properties/t0.md)
and [submetacompact](../properties/submetacompact.md),
then $X$ has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

[Submetacompactness makes singleton closures compact](t0-submetacompact-nonempty-implies-has-closed-point.md).
Each therefore contains a closed point by the $T_0$ assumption.

A closed singleton is countable. Hence it can be separated
by disjoint open neighbourhoods from a closed discrete set missing it.
The standard simplex is compact and metrizable, hence sequential.
Thus every singular simplex has
[image with compact closure](compact-closures-of-sequential-images.md).
Apply the [compact simplex closure criterion](aspherical-compact-simplex-closures-torsion.md). $\blacksquare$
