---
name: 'The base of a space with attached lines inherits well-filteredness'
kind: transfer
operator: attached-lines
clauses:
  - [~result.well-filtered, arg1.well-filtered]
status: lean
lean: TopologyByExample.AttachedLines.wellFiltered
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.wellFiltered"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
is [well-filtered](../properties/well-filtered.md), then so is $X$.

## Proof

Write $i$ and $r$ for the [zero section and projection](attached-lines-zero-section.md).
Let $\mathcal K$ be a filtered family of compact saturated sets in $X$
whose intersection lies in an open set $U$. Replace each $K$ by the
saturation of $i(K)$. These sets are still filtered and compact,
since an open cover of a set covers its saturation. Each lies in
$r^{-1}(K)$, so their intersection lies in $r^{-1}(U)$. By
well-filteredness one lies in $r^{-1}(U)$, giving $K\subseteq U$. $\blacksquare$
