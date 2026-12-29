---
name: CW structures on closed topological three-manifolds
kind: general
concerns: {properties: [compact, t2, locally-n-euclidean, cw-complex]}
status: lean
lean: TopologyByExample.PL.cwComplexSpace_of_three
---
## Statement

Every [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space $X$
[locally homeomorphic to $\mathbb R^3$](../properties/locally-n-euclidean.md)
admits a [CW structure](../properties/cw-complex.md).

## Proof

Take a [finite triangulation](closed-three-manifold-triangulation.md).
The relative interiors of the simplices are the open cells. Each
closed simplex is a closed ball with boundary the union of its
proper faces. The cells are closure-finite and the topology is
the [weak topology of the simplices](../glossary/simplicial-complex.md).
Transporting these cells by the triangulating homeomorphism gives
the prescribed topology on $X$. $\blacksquare$
