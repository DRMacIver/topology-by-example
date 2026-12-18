---
name: Countable dimensionality descends from a uniform ultrafilter attachment
kind: transfer
operator: ultrafilter-attachment
clauses: [[~result.countable-dimensional, arg1.countable-dimensional]]
status: lean
lean: TopologyByExample.UniformAttachment.countableDimensional_of_attachment
lean_proof: "fun _ ↦ TopologyByExample.UniformAttachment.countableDimensional_of_attachment"
---
## Statement

If the [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ is [countable-dimensional](../properties/countable-dimensional.md), then so is $X$.

## Proof

The space $X$ is a [closed subspace](ultrafilter-attachment-closed-base.md) of
$\mathcal U(X)$. If $\mathcal U(X)$ is the union of countably many zero-dimensional subspaces
$A_n$, then $X$ is the union of the sets $A_n \cap X$, and each of these is zero-dimensional,
being a subspace of a zero-dimensional space. $\blacksquare$
