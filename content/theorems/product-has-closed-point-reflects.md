---
name: Products reflect having a closed point
kind: transfer
operator: product
clauses:
  - [~result.has-closed-point, arg1.has-closed-point]
  - [~result.has-closed-point, arg2.has-closed-point]
status: lean
lean: TopologyByExample.GapTransfers.hasClosedPoint_prod_iff
lean_proof: "⟨fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hasClosedPoint_prod_iff.1 h).1), fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hasClosedPoint_prod_iff.1 h).2)⟩"
---
## Statement

If the [product](../operators/product.md) $X \times Y$ [has a closed point](../properties/has-closed-point.md), then both $X$ and $Y$ do.

## Proof

If $\{(x, y)\}$ is closed in $X \times Y$, then $\{x\}$ and $\{y\}$ are closed as preimages under $x' \mapsto (x', y)$ and $y' \mapsto (x, y')$. $\blacksquare$
