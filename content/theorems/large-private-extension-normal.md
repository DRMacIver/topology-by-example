---
name: Normality of large private extensions
kind: transfer
operator: large-private-extension
clauses:
  - [~arg1.normal, result.normal]
status: lean
lean: TopologyByExample.LargePrivateExtension.normal
lean_proof: 'fun _ ↦ TopologyByExample.LargePrivateExtension.normal'
---
## Statement

The [large private extension](../operators/large-private-extension.md)
of a [normal](../properties/normal.md) space is normal.

## Proof

Given disjoint closed sets $A,B$ in the extension, choose disjoint
open neighbourhoods $U,V$ of $i^{-1}(A),i^{-1}(B)$ in $X$. Then
$$
(\pi^{-1}(U)\setminus B)\cup(A\setminus i(X)),
\qquad
(\pi^{-1}(V)\setminus A)\cup(B\setminus i(X))
$$
are disjoint neighbourhoods of $A,B$. They are open because the added
points are isolated. $\blacksquare$
