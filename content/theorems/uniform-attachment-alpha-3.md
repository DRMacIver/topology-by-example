---
name: 'Property $\alpha_3$ descends from a uniform ultrafilter attachment'
kind: transfer
operator: ultrafilter-attachment
clauses: [[~result.alpha-3, arg1.alpha-3]]
status: lean
lean: TopologyByExample.UniformAttachment.alpha_of_attachment
lean_proof: "fun _ ↦ TopologyByExample.UniformAttachment.alpha_of_attachment (k := .three)"
---
## Statement

If the [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ has [property $\alpha_3$](../properties/alpha-3.md), then so does $X$.

## Proof

The space $X$ is a [closed subspace](ultrafilter-attachment-closed-base.md) of $\mathcal U(X)$,
and [property $\alpha_3$ passes to subspaces](alpha-properties-hereditary.md). $\blacksquare$
