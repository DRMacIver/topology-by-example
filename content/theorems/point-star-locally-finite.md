---
name: Local finiteness of a star of finite spaces
kind: transfer
operator: point-star
clauses:
  - [~arg1.finite, result.locally-finite]
status: lean
lean: TopologyByExample.PointStar.locallyFinite
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PointStar.locallyFinite"
---
## Statement

For [finite](../properties/finite.md) $X$, the
[star of pointed copies](../operators/point-star.md) is
[locally finite](../properties/locally-finite.md).

## Proof

Each branch together with the hub is a finite open set. The hub has
an open singleton, even when there are no branches. $\blacksquare$
