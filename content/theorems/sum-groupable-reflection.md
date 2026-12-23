---
name: Groupable ω-subcovers pass to summands
kind: transfer
operator: sum
clauses:
  - [~result.omega-choose-groupable, arg1.omega-choose-groupable]
  - [~result.omega-choose-groupable, arg2.omega-choose-groupable]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_sum
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_sum h).1,
  fun h ↦ (TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_sum h).2⟩
---
## Statement

If a [disjoint sum](../operators/sum.md) $X\sqcup Y$ has the
[groupable ω-subcover property](../properties/omega-choose-groupable.md), then so do $X$ and $Y$.

## Proof

Each summand is a closed subspace of $X\sqcup Y$, and the property
[passes to closed subspaces](groupable-closed-subspaces.md). $\blacksquare$
