---
name: Countable homeomorphism groups pass to sums with a connected summand
kind: transfer
operator: sum
clauses:
  - [~arg1.connected, ~arg1.countable-homeomorphism-group, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~arg2.connected, ~arg1.countable-homeomorphism-group, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
status: lean
lean: TopologyByExample.IndependentProjection.countableHomeomorphismGroup_sum_iff_of_connected
lean_proof: >-
  ⟨fun hc hx hy ↦ (TopologyByExample.IndependentProjection.countableHomeomorphismGroup_sum_iff_of_connected
    (X := X) (Y := Y) (Or.inl hc)).mpr ⟨hx, hy⟩,
   fun hc hx hy ↦ (TopologyByExample.IndependentProjection.countableHomeomorphismGroup_sum_iff_of_connected
    (X := X) (Y := Y) (Or.inr hc)).mpr ⟨hx, hy⟩⟩
---
## Statement

Suppose that $X$ and $Y$ have
[countable homeomorphism groups](../properties/countable-homeomorphism-group.md)
and at least one is [connected](../properties/connected.md). Then the
[sum](../operators/sum.md) $X\sqcup Y$ has a countable homeomorphism group.

## Proof

Write $K$ for the product of the two summand groups, acting on the sum
by separate homeomorphisms on the two summands. It is countable.
Taking the connected summand first, the
[double coset description](sum-connected-double-cosets.md) gives the full
group as $K\cup KtK$ for a single $t$. Since $KtK$ is an image of
$K\times K$, it too is countable. $\blacksquare$
