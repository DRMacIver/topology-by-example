---
name: 'Property $\alpha_{1.5}$ descends from a uniform ultrafilter attachment'
kind: transfer
operator: ultrafilter-attachment
clauses: [[~result.alpha-1-5, arg1.alpha-1-5]]
status: lean
lean: TopologyByExample.UniformAttachment.alpha_of_attachment
lean_proof: "fun _ ↦ TopologyByExample.UniformAttachment.alpha_of_attachment (k := .half)"
---
## Statement

If the [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ has [property $\alpha_{1.5}$](../properties/alpha-1-5.md), then so does $X$.

## Proof

The space $X$ is a [closed subspace](ultrafilter-attachment-closed-base.md) of $\mathcal U(X)$,
and [property $\alpha_{1.5}$ passes to subspaces](alpha-properties-hereditary.md). $\blacksquare$
