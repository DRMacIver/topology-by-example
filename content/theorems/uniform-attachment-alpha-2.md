---
name: 'Property $\alpha_2$ descends from a uniform ultrafilter attachment'
kind: transfer
operator: ultrafilter-attachment
clauses: [[~result.alpha-2, arg1.alpha-2]]
status: lean
lean: TopologyByExample.UniformAttachment.alpha_of_attachment
lean_proof: "fun _ ↦ TopologyByExample.UniformAttachment.alpha_of_attachment (k := .two)"
---
## Statement

If the [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ has [property $\alpha_2$](../properties/alpha-2.md), then so does $X$.

## Proof

The space $X$ is a [closed subspace](ultrafilter-attachment-closed-base.md) of $\mathcal U(X)$,
and [property $\alpha_2$ passes to subspaces](alpha-properties-hereditary.md). $\blacksquare$
