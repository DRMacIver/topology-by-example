---
name: Finite homeomorphism groups pass to sums with a connected summand
kind: transfer
operator: sum
clauses:
  - [~arg1.connected, ~arg1.finite-homeomorphism-group, ~arg2.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~arg2.connected, ~arg1.finite-homeomorphism-group, ~arg2.finite-homeomorphism-group, result.finite-homeomorphism-group]
status: lean
lean: TopologyByExample.IndependentProjection.finiteHomeomorphismGroup_sum_iff_of_connected
lean_proof: >-
  ⟨fun hc hx hy ↦ (TopologyByExample.IndependentProjection.finiteHomeomorphismGroup_sum_iff_of_connected
    (X := X) (Y := Y) (Or.inl hc)).mpr ⟨hx, hy⟩,
   fun hc hx hy ↦ (TopologyByExample.IndependentProjection.finiteHomeomorphismGroup_sum_iff_of_connected
    (X := X) (Y := Y) (Or.inr hc)).mpr ⟨hx, hy⟩⟩
---
## Statement

Suppose that $X$ and $Y$ have
[finite homeomorphism groups](../properties/finite-homeomorphism-group.md)
and at least one is [connected](../properties/connected.md). Then the
[sum](../operators/sum.md) $X\sqcup Y$ has a finite homeomorphism group.

## Proof

The subgroup $K$ preserving the summands is finite, since it is the
product of the two summand groups. By the
[double coset description](sum-connected-double-cosets.md), after
interchanging the labels of the summands if necessary, a single
homeomorphism $t$ suffices to write the full group as $K\cup KtK$.
The second set has at most $|K|^2$ elements. $\blacksquare$
