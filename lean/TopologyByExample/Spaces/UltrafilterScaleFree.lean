/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleLadder
public import TopologyByExample.Theorems.TowerUltrafilterPoints

/-!
# Free ultrafilters extending a descending sequence modulo finite

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics

/-- Adjoin the cofinite sets to a descending sequence, and extend
the resulting proper filter to an ultrafilter. -/
theorem free_extension (q : BoundingIndex → Set ℕ) (h : ∀ a, (q a).Infinite ∧
    ∀ b < a, q a ⊆* q b) : ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ atTop ∧ ∀ a, q a ∈ U := by
  obtain ⟨a⟩ : Nonempty BoundingIndex := by
    rw [← Cardinal.mk_ne_zero_iff, cardinal_boundingIndex]
    exact (Cardinal.aleph0_pos.trans aleph0_lt_boundingNumber).ne'
  have hq {a b} (hab : a ≤ b) : q b ⊆* q a := by
    rcases hab.eq_or_lt with rfl | h'
    · exact .rfl
    exact (h b).2 a h'
  let F : Filter ℕ :=
    { sets := {s | ∃ b, q b ⊆* s}
      univ_sets := ⟨a, almostSubset_of_subset (subset_univ _)⟩
      sets_of_superset := fun ⟨b, hb⟩ hst ↦ ⟨b, hb.trans_subset hst⟩
      inter_sets := by
        rintro s t ⟨b, hb⟩ ⟨c, hc⟩
        rcases le_total b c with hbc | hbc
        · exact ⟨c, TowerUltrafilter.almostSubset_inter ((hq hbc).trans hb) hc⟩
        · exact ⟨b, TowerUltrafilter.almostSubset_inter hb ((hq hbc).trans hc)⟩ }
  have : F.NeBot := by
    constructor
    intro he
    have he' : (∅ : Set ℕ) ∈ F := by rw [he]; simp
    obtain ⟨b, hb⟩ := he'
    exact hb.infinite (h b).1 finite_empty
  have hu : F ≤ cofinite := fun _ hs ↦
    ⟨a, (mem_cofinite.mp hs).subset fun _ hx ↦ hx.2⟩
  refine ⟨Ultrafilter.of F, (Ultrafilter.of_le F).trans ?_, fun b ↦ Ultrafilter.of_le F ?_⟩
  · rwa [← Nat.cofinite_eq_atTop]
  · exact ⟨b, AlmostSubset.refl _⟩

end TopologyByExample.MichaelScale
