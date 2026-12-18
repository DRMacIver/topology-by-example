---
name: 'Property $\alpha_4$ descends from a uniform ultrafilter attachment'
kind: transfer
operator: ultrafilter-attachment
clauses: [[~result.alpha-4, arg1.alpha-4]]
status: lean
lean: TopologyByExample.UniformAttachment.alpha_of_attachment
lean_proof: "fun _ ↦ TopologyByExample.UniformAttachment.alpha_of_attachment (k := .four)"
---
## Statement

If the [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ has [property $\alpha_4$](../properties/alpha-4.md), then so does $X$.

## Proof

The space $X$ is a [closed subspace](ultrafilter-attachment-closed-base.md) of $\mathcal U(X)$,
and [property $\alpha_4$ passes to subspaces](alpha-properties-hereditary.md). $\blacksquare$
