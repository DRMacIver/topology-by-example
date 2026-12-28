---
name: Quasicomponents of large private extensions
kind: transfer
operator: large-private-extension
clauses:
  - [~result.connected-quasicomponents, arg1.connected-quasicomponents]
status: lean
lean: TopologyByExample.LargePrivateExtension.connectedQuasicomponents
lean_proof: 'fun _ ↦ TopologyByExample.LargePrivateExtension.connectedQuasicomponents'
---
## Statement

If the [large private extension](../operators/large-private-extension.md)
of $X$ has [connected quasicomponents](../properties/connected-quasicomponents.md),
then so does $X$.

## Proof

If $x,y$ belong to different components of $X$, so do $i(x),i(y)$
in the extension, since $\pi$ takes connected sets to connected sets.
A clopen set separating $i(x)$ from $i(y)$ therefore exists. Its
inverse image under $i$ separates $x$ from $y$ in $X$. $\blacksquare$
