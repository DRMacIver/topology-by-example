---
name: "Indiscrete double is collectionwise Hausdorff"
kind: transfer
operator: indiscrete-double
clauses:
  - [result.collectionwise-hausdorff]
status: lean
lean: TopologyByExample.IndiscreteProd.collectionwiseHausdorff
lean_proof: "@TopologyByExample.IndiscreteProd.collectionwiseHausdorff _ _ _ _ _ ⟨⟨⟨false⟩, ⟨true⟩, fun h ↦ Bool.false_ne_true (congrArg TopologyByExample.IndiscreteBool.val h)⟩⟩"
---
## Statement

For every topological space $X$, the [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Let $D \subseteq X \times I_2$ be a closed discrete subset. If $(x, i) \in D$, then since every
closed set in $X \times I_2$ is saturated along the indiscrete factor, $(x, j) \in D$ for
every $j$ in the nontrivial indiscrete factor. Choosing $j \neq i$, every open neighbourhood
of $(x, i)$ also contains $(x, j)$, contradicting discreteness of $D$. Thus $D = \emptyset$,
and the separation condition holds vacuously. $\blacksquare$
