---
name: Homotopy groups of weak Hausdorff subspaces of ray spaces
kind: general
concerns: {operators: [ray-resolution], properties: [weak-hausdorff, aspherical, finite-fundamental-group]}
status: lean
lean: TopologyByExample.RayResolution.homotopy_of_embedding
---
## Statement

If $S$ is a [weak Hausdorff](../properties/weak-hausdorff.md)
subspace of a [ray space](../operators/ray-resolution.md),
then $\pi_n(S,s)$ is trivial for every $s\in S$ and every
$n\geq1$.

## Proof

A continuous injection of a circle into $S$ would be an
embedding, since each closed subset of the circle is compact
Hausdorff and hence has closed image in $S$. Composing with
the inclusion would give an
[embedded circle in a ray space](ray-space-no-embedded-circle.md),
which is impossible. The
[vanishing criterion for weak Hausdorff spaces without injective
circles](weak-hausdorff-no-circle-homotopy.md) applies.
$\blacksquare$
