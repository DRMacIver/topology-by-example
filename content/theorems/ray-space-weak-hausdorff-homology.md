---
name: Singular homology of weak Hausdorff subspaces of ray spaces
kind: general
concerns: {operators: [ray-resolution], properties: [weak-hausdorff, acyclic, trivial-first-homology]}
status: lean
lean: TopologyByExample.RayResolution.homology_of_embedding
---
## Statement

Let $S$ be a [weak Hausdorff](../properties/weak-hausdorff.md)
subspace of a [ray space](../operators/ray-resolution.md).
Then its [singular homology](../glossary/singular-homology.md)
satisfies $H_n(S;R)=0$ for every $n\geq1$ and every commutative
ring $R$.

## Proof

The positive [homotopy groups of $S$](ray-space-weak-hausdorff-homotopy.md)
vanish at every basepoint. The
[corresponding vanishing of positive homology](trivial-positive-homotopy-implies-trivial-positive-homology.md)
holds without a connectedness assumption. $\blacksquare$
