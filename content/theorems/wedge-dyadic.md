---
name: Closed-point wedges of dyadic compacta are dyadic
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.dyadic, ~arg2.dyadic, result.dyadic]
status: lean
lean: TopologyByExample.CompactHausdorff.wedge_dyadic
lean_proof: "fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.CompactHausdorff.wedge_dyadic"
---
## Statement

For [dyadic](../properties/dyadic.md) compacta $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is dyadic.

## Proof

The disjoint sum $X \sqcup Y$ is dyadic, and the quotient map $X \sqcup Y \to X \vee Y$ exhibits the compact Hausdorff space $X \vee Y$ as a continuous image of a Cantor cube. $\blacksquare$
