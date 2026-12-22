/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.NumberOfOpenSets.Weight.Bound

/-!
# Compact images of the Stone–Čech remainder with hereditary countable cellularity

The weight restriction in one formulation is automatic. A discrete subspace has
a disjoint family of open singletons, so hereditary countable cellularity bounds
the spread. The weight bound for locally compact regular spaces then applies.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CompactHereditaryCellularity

private theorem weight_bound {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (h : ∀ A : Set X, topCellularity A ≤ ℵ₀) : topWeight X ≤ 𝔠 := by
  refine (show topWeight X ≤ Cardinals.weight X from le_max_right _ _).trans ?_
  apply ShelahWeight.weight_le_two_pow ℵ₀ le_rfl
  intro D hd
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  have hc : Cardinals.cellularity D ≤ ℵ₀ := max_le le_rfl (h D)
  exact (Cardinals.mk_le_card D).trans ((Cardinals.card_le_cellularity_of_discrete D).trans hc)

/-- TBE-OP-1692 and TBE-OP-1312 differ only by a redundant weight bound. -/
theorem iff_weight :
    Opit1SetTheoretic.HartVanMillHereditarilyCccCompactImageBetaNatRemainder ↔
      SpmAndArxivSurveys.HartVanMillHereditarilyCccCompactWeightCImageRemainder := by
  constructor
  · intro h X _ hc ht hn _ hd
    exact h X hn hc ht hd
  · intro h X _ hn hc ht hd
    exact h X hn (weight_bound hd) hd

end TopologyByExample.OpenProblems.Resolved.CompactHereditaryCellularity
