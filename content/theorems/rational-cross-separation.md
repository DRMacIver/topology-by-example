---
name: Separation in rational crosses
kind: transfer
operator: rational-cross
clauses:
  - [~arg1.t2, result.t2]
  - [~arg1.regular, result.regular]
  - [~result.completely-normal, arg1.completely-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.RationalCross.isClosedEmbedding_horizontal
lean_proof: "⟨fun _ ↦ inferInstance, fun _ ↦ inferInstance, fun _ ↦ (TopologyByExample.RationalCross.isClosedEmbedding_horizontal (X := X) 0).isInducing.completelyNormalSpace, fun _ ↦ (TopologyByExample.RationalCross.isClosedEmbedding_horizontal (X := X) 0).isInducing.perfectlyNormalSpace⟩"
---
## Statement

Since the [rational cross](../operators/rational-cross.md) over $X$ is a subspace of the product of $X$ with the
real line, it inherits Hausdorffness and regularity from $X$. Complete and
perfect normality pass from the cross to $X$ by restriction to a horizontal
section.
