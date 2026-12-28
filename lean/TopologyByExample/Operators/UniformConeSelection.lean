/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.FrechetSelectionProducts
public import TopologyByExample.Theorems.SparseTwin013

/-!
# Strong and strict Fréchet selection on uniform-height cones

Away from the apex use the product with an interval. At the apex the
decreasing sequence of uniform strips handles arbitrary selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

private theorem select_apex (A : ℕ → Set (UniformCone X)) (ha : ∀ n, apex ∈ closure (A n)) :
    ∃ u : ℕ → UniformCone X, (∀ n, u n ∈ A n) ∧ Tendsto u atTop (𝓝 apex) := by
  have he (n : ℕ) : ∃ p ∈ A n, height p < 1 / ((n : ℝ) + 1) := by
    obtain ⟨p, hp, hA⟩ := mem_closure_iff_nhds.mp (ha n) _
      (strip_mem_nhds (Nat.one_div_pos_of_nat (n := n)))
    exact ⟨p, hA, hp⟩
  choose u hu ht using he
  refine ⟨u, hu, fun U hU ↦ ?_⟩
  obtain ⟨ε, hε, hs⟩ := exists_strip_subset hU
  have hl := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
  exact (hl.eventually_lt_const hε).mono fun n hn ↦ hs ((ht n).trans hn)

/-- Strong selection is invariant under taking the uniform-height cone. -/
theorem strong_iff : StronglyFrechetUrysohn (UniformCone X) ↔ StronglyFrechetUrysohn X := by
  refine ⟨fun h ↦ h.inducing isEmbedding_base.isInducing, fun h A p hd hp ↦ ?_⟩
  cases p with
  | none => exact select_apex A hp
  | some q =>
    exact (h.prod (Y := ConeHeight)).at_open_image continuous_of
      isOpenEmbedding_of.isOpenMap A q hd hp

/-- Strict selection is invariant under taking the uniform-height cone. -/
theorem strict_iff : StrictlyFrechetUrysohn (UniformCone X) ↔ StrictlyFrechetUrysohn X := by
  refine ⟨fun h ↦ h.inducing isEmbedding_base.isInducing, fun h A p hp ↦ ?_⟩
  cases p with
  | none => exact select_apex A hp
  | some q =>
    exact (h.prod (Y := ConeHeight)).at_open_image continuous_of
      isOpenEmbedding_of.isOpenMap A q hp

end TopologyByExample.UniformCone
