---
name: Sequentiality and the Fréchet–Urysohn property in the right attachment
kind: transfer
operator: right-attachment
clauses:
  - [~result.sequential, arg1.sequential]
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
status: lean
lean: TopologyByExample.RightAttachment.sequential_of_attachment
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.RightAttachment.sequential_of_attachment,
  fun h ↦ by let := h; exact TopologyByExample.RightAttachment.frechetUrysohn_of_attachment⟩
---
## Statement

If the [right attachment](../operators/right-attachment.md) is sequential,
then so is $X$. If it is Fréchet–Urysohn, then so is $X$.

## Proof

Sequentiality passes to the open subspace $\mathbb Q\times X$ and then
to its quotient $X$ under the second projection. The Fréchet–Urysohn
property passes to the subspace $\{0\}\times X$. $\blacksquare$
