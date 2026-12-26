---
name: Homology maps into ray spaces with weak Hausdorff image
kind: general
concerns: {operators: [ray-resolution], properties: [weak-hausdorff, trivial-first-homology], spaces: [projective-rays]}
status: lean
lean: TopologyByExample.RayResolution.homologyMap_eq_zero_of_weakHausdorff_range
---
## Statement

Let $f:Z\to R(X)$ be a continuous map to a
[ray space](../operators/ray-resolution.md). If $f(Z)$ is
[weak Hausdorff](../properties/weak-hausdorff.md) in its
subspace topology, then the map
$$
 f_*:H_n(Z;A)\longrightarrow H_n(R(X);A)
$$
on [singular homology](../glossary/singular-homology.md) is
zero for every $n\geq1$ and every commutative ring $A$.

## Proof

Factor $f$ through its image. The induced map factors through
$H_n(f(Z);A)$, which
[vanishes](ray-space-weak-hausdorff-homology.md). $\blacksquare$

## Notes

The [rays over the finite projective plane](../spaces/projective-rays/index.md)
inherit [nonzero torsion in first integral homology](../spaces/antipodal-sign-triples/torsion-free-homology.md)
by the [homology comparison](ray-space-homology.md). Any map
whose induced homomorphism hits a nonzero class there must have
an image that fails the weak Hausdorff condition.
