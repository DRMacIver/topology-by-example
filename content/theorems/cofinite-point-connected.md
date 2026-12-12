---
name: Connectedness of a cofinite-point extension
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.connected, arg1.finite, result.connected]
  - [~arg1.t1, arg1.has-isolated-point, result.connected]
lean_proof: >-
  ⟨fun _ ↦ or_iff_not_imp_left.mpr (fun hn ↦ by
  have : Infinite X := ⟨hn⟩; exact TopologyByExample.CofinitePoint.preconnected),
  fun _ ↦ or_iff_not_imp_left.mpr TopologyByExample.CofinitePoint.preconnected_of_no_isolated⟩
status: lean
lean: TopologyByExample.CofinitePoint.preconnected
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is [connected](../properties/connected.md) if $X$ is infinite and
connected, or if $X$ is [T₁](../properties/t1.md) without isolated points.

## Proof

When $X$ is infinite, it is dense in the extension, and the closure
of a connected set is connected. For the second assertion, any separation
would have a nonempty clopen side missing the new point. That side is
finite since its complement contains the new point. In a T₁ space each
point of a finite open set is isolated, a contradiction. $\blacksquare$
