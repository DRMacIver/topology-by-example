/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Theorems.BorelSelectionImages

/-!
# Concentrated sets under Borel's conjecture

Use two disjoint sequences of indices for balls, one for a countable set of
concentration and one for the exceptional points left over. This suffices
for strong measure zero even without hereditary concentration.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

open Set Metric

namespace TopologyByExample.OpenProblems.Resolved.ConcentratedBorelImages

open SelectionPrinciples SelectionAndReals

/-- Under Borel's conjecture, the identity map witnesses TBE-OP-4286. -/
public theorem image (h : BorelConjecture) :
    HereditarilyConcentratedImpliesContinuousImageOfNuSet := by
  intro X hX
  obtain ⟨C, _, hc, hcon⟩ := hX X Subset.rfl
  have hx : X.Countable := by
    apply h
    intro ε he
    obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hc
    let U := ⋃ n, ball (f n) (ε (Nat.pair 0 n))
    have hC : C ⊆ U := by
      intro x hx
      obtain ⟨n, rfl⟩ := hf hx
      exact mem_iUnion.mpr ⟨n, mem_ball_self (he _)⟩
    obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp
      (hcon U (isOpen_iUnion fun _ => isOpen_ball) hC)
    let d (i : ℕ) := if i.unpair.1 = 0 then f i.unpair.2 else g i.unpair.2
    refine ⟨d, fun x hm => mem_iUnion.mpr ?_⟩
    by_cases hu : x ∈ U
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hu
      exact ⟨Nat.pair 0 i, by simpa [d] using hi⟩
    · obtain ⟨i, rfl⟩ := hg ⟨hm, hu⟩
      refine ⟨Nat.pair 1 i, ?_⟩
      simpa [d] using mem_ball_self (x := g i) (he (Nat.pair 1 i))
  have : Countable X := hx.to_subtype
  exact ⟨X, id, fun N _ => to_countable N, continuous_id, Function.surjective_id⟩

end TopologyByExample.OpenProblems.Resolved.ConcentratedBorelImages
