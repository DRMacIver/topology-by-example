---
name: 'Property $\alpha_1$ descends from a uniform ultrafilter attachment'
kind: transfer
operator: ultrafilter-attachment
clauses: [[~result.alpha-1, arg1.alpha-1]]
status: lean
lean: TopologyByExample.UniformAttachment.alpha_of_attachment
lean_proof: "fun _ ↦ TopologyByExample.UniformAttachment.alpha_of_attachment (k := .one)"
---
## Statement

If the [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ has [property $\alpha_1$](../properties/alpha-1.md), then so does $X$.

## Proof

The space $X$ is a [closed subspace](ultrafilter-attachment-closed-base.md) of $\mathcal U(X)$,
and [property $\alpha_1$ passes to subspaces](alpha-properties-hereditary.md). $\blacksquare$
