---
name: Coherence passes from a private extension to the original space
kind: transfer
operator: private-extension
clauses:
  - [~result.coherent, arg1.coherent]
status: lean
lean: TopologyByExample.PrivateExtension.coherent_base
lean_proof: 'fun h ↦ by let := h; exact TopologyByExample.PrivateExtension.coherent_base'
---
## Statement

If the [private extension](../operators/private-extension.md) $P(X)$ of $X$ is
[coherent](../properties/coherent.md), then so is $X$.

## Proof

Let $\pi$ be the projection of $P(X)$ onto $X$, and let $K$ be a compact
[saturated](../glossary/specialisation-preorder.md) subset of $X$. An open set containing a point of $X$ contains both of
its leaves. Hence finitely many open sets covering $K$ also cover
$\pi^{-1}(K)$, which is therefore compact. It is saturated since $\pi$ is
continuous.

For compact saturated sets $K$ and $L$ in $X$, coherence of $P(X)$ shows that
$\pi^{-1}(K)\cap\pi^{-1}(L)=\pi^{-1}(K\cap L)$ is compact. Intersecting with
the closed subspace $X$ gives the compact set $K\cap L$. $\blacksquare$
