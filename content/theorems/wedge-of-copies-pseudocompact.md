---
name: Pseudocompact wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~result.pseudocompact, arg1.pseudocompact]
  - [~arg1.t1, ~result.pseudocompact, arg1.strongly-connected, arg2.pseudocompact]
  - [~arg1.pseudocompact, ~arg2.compact, result.pseudocompact]
  - [~arg1.compact, ~arg2.pseudocompact, result.pseudocompact]
  - [~arg1.pseudocompact, ~arg2.sequentially-compact, result.pseudocompact]
  - [~arg1.sequentially-compact, ~arg2.pseudocompact, result.pseudocompact]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.pseudocompactSpace_right
lean_proof: "⟨fun h0 ↦ by have := h0; exact TopologyByExample.WedgeOfCopies.pseudocompactSpace_left (X := X) (L := Y), fun h0 h1 ↦ or_iff_not_imp_left.2 fun h2 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.pseudocompactSpace_right (X := X) (L := Y) h2, fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.pseudocompactSpace_of_compact_right, fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.pseudocompactSpace_of_compact_left, fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.pseudocompactSpace_of_seqCompact_right, fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.pseudocompactSpace_of_seqCompact_left⟩"
---
## Statement

Let $X$ and $L$ be nonempty spaces, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. If the wedge is [pseudocompact](../properties/pseudocompact.md), then so is $X$. If moreover $X$ is a [T₁ space](../properties/t1.md) that is not [strongly connected](../properties/strongly-connected.md), then $L$ is pseudocompact as well. Conversely, the wedge is pseudocompact if one of the two spaces is pseudocompact and the other is [compact](../properties/compact.md) or [sequentially compact](../properties/sequentially-compact.md).

## Proof

Continuous images of pseudocompact spaces are pseudocompact, and $X$ is a continuous image of the wedge. The wedge is a continuous image of $X\times L$. This product is pseudocompact if one factor is pseudocompact and the other is [compact](product-pseudocompact-compact-factor.md) or [sequentially compact](product-pseudocompact-sequentially-compact-factor.md).

Let the wedge be pseudocompact, and let $f:X\to\mathbb R$ be continuous and not constant. We can choose $f$ with $f(x_0)=0$ and $f\ge 0$, and then there is an $x\in X$ with $c=\tfrac12f(x)>0$. The function $u=\max(f-c,0)$ vanishes on a neighbourhood of $x_0$, and $u(x)=c$. Let $g:L\to\mathbb R$ be continuous. Then $h([y,l])=u(y)g(l)$ defines a continuous function on the wedge: it vanishes on a neighbourhood of the vertex, and the complement of the vertex is an open subspace with the product topology. So $h$ is bounded. Since $h([x,l])=c\,g(l)$, the function $g$ is bounded. $\blacksquare$
