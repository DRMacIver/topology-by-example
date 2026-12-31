---
name: 'Pseudoradiality and sequential compactness at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.pseudoradial, arg1.pseudoradial]
  - [~arg1.pseudoradial, result.sequentially-compact]
status: lean
lean: TopologyByExample.OnePointTests.seqCompact_pseudo
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.OnePointTests.pseudo_of_onePoint X t h,
  fun h ↦ @TopologyByExample.OnePointTests.seqCompact_pseudo X t h⟩
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [pseudoradial](../properties/pseudoradial.md), so is $X$.
If $X$ is pseudoradial then $X^*$ is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Suppose $X^*$ is pseudoradial. If $A\subseteq X$ contains the limits
in $X$ of its transfinite sequences, then $A\cup\{\infty\}$ contains
the limits of its transfinite sequences in $X^*$. Indeed, convergence
to a point of the open subspace $X$ puts a whole tail in $A$. Thus
$A\cup\{\infty\}$ is closed in $X^*$ and $A$ is closed in $X$.

Now suppose $X$ is pseudoradial. This passes to closed subspaces
since limits of transfinite sequences stay in the subspace. Each
closed compact subspace is therefore
[sequentially compact](countably-compact-pseudoradial-sequentially-compact.md).
Apply the [closed compact subspace test](one-point-sequentially-compact-subspace-test.md).
$\blacksquare$
