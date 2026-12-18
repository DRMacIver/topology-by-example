---
name: "Recognising the real line by covering dimension"
kind: characterisation
hypotheses: [t0, real-tvs-topology, nondegenerate, dim-at-most-one]
spaces: [real-line]
status: lean
lean: TopologyByExample.VectorRecognition.line
---
## Statement

A [nondegenerate](../properties/nondegenerate.md) [$T_0$](../properties/t0.md)
[real topological vector space](../properties/real-tvs-topology.md) of
[covering dimension at most one](../properties/dim-at-most-one.md)
is homeomorphic to the [real line](../spaces/real-line/index.md).

## Proof

The additive group is Hausdorff because it is $T_0$. If $v,w$ are
independent then $(s,t)\mapsto sv+tw$ embeds the compact unit square
as a closed subspace. The square has covering dimension two, whereas
closed subspaces inherit the upper bound one. Thus a single nonzero
vector forms a basis. Coordinates in this basis give a homeomorphism
with $\mathbb R$ by uniqueness of the Hausdorff vector topology in
finite dimension. $\blacksquare$
