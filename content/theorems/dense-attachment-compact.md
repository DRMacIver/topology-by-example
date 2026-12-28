---
name: Compactness of repeated dense attachments
kind: transfer
operator: dense-attachment
clauses:
  - [~arg1.t1, ~arg2.t1, ~arg1.compact, ~arg2.compact, result.compact]
status: lean
lean: TopologyByExample.DenseAttachment.compact
lean_proof: "fun x t a b ↦ by have := x; have := t; have := a; have := b; exact TopologyByExample.DenseAttachment.compact"
---
## Statement

The [repeated dense attachment](../operators/dense-attachment.md) of two [compact](../properties/compact.md) [T₁](../properties/t1.md) spaces is compact.

## Proof

In $X\times T^{\mathbb N}$ the restriction on each coordinate $n$ is closed. Either $z_n=t$, or $x=d_n$ and $z_m=t$ for all $m\ne n$. Thus the attachment is closed in a compact product. When there is no dense sequence or no root, the definition gives the compact product $X\times T$ directly. $\blacksquare$
