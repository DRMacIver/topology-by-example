/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactStage
public import TopologyByExample.Spaces.AlphaTwoAdjacentFusion

/-!
# A plan choosing a diagonal as well as a triangle

Use strips in the visible projection to handle null arrays. Prescribing the
first coordinates of the whole strip protects the triangle and the diagonal
through all subsequent stages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F)


variable {α : OmegaOne}

/-- Prescribe the whole first-coordinate image of a visibly null strip. -/
def Diagonal (c : Iio α → Char) (a : Matrix) (Q : Set K) : Prop :=
  (∀ i, Tendsto (fun j ↦ view c (a (i, j))) atTop (𝓝 0)) →
    ∃ b : ℕ → ℕ, StrictMono b ∧ Tendsto (view c ∘ a) (strips b) (𝓝 0) ∧
      (fun p ↦ (a p).1) '' strip b = Q

/-- The plan for a group with α₂ but without α₁.₅. -/
def diagonalPlan : Plan := ⟨Wide, fun _ ↦ Diagonal⟩

theorem strip_diag {b : ℕ → ℕ} (hb : StrictMono b) :
    Tendsto (fun n ↦ (n, b (n + 1))) atTop (strips b) := by
  have hi : Injective (fun n ↦ (n, b (n + 1))) := fun _ _ h ↦ (Prod.mk.inj h).1
  refine tendsto_inf.mpr ⟨by rw [← Nat.cofinite_eq_atTop]; exact hi.tendsto_cofinite,
    tendsto_principal.mpr (Eventually.of_forall fun n ↦ ⟨n, hb.id_le n, rfl⟩)⟩

variable {A : Set (Set K)} (c : Iio α → Char) (a : Matrix)

private theorem choose_strip (ha : A.Countable) (hr : range row ⊆ A) (hg : Tall A)
    (had : Admissible A) :
    ∃ Q, Tall (insert Q A) ∧ Admissible (insert Q A) ∧
      (∃ P ⊆ Q, Triangle A c a P) ∧ Diagonal c a Q := by
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  by_cases h : ∀ i, Tendsto (fun j ↦ view c (a (i, j))) atTop (𝓝 0)
  · obtain ⟨b, hb, ht, hh⟩ := fuse_strip (a := view c ∘ a) ha hg h continuous_fst rfl
    refine ⟨_, hh, ?_, ⟨_, image_mono (triangle_subset_strip hb), fun _ _ ↦
      ⟨range b, infinite_range_of_injective hb.injective,
        ht.mono_left (corners_le_strips hb), rfl⟩⟩, fun _ ↦ ⟨b, hb, ht, rfl⟩⟩
    · rintro P (rfl | hp) d hd
      · exact null_of_tendsto ((hd.tendsto' 0 0 (map_zero _)).comp ht.fst_nhds)
      exact had P hp d hd
  refine ⟨row 0, ?_, ?_, ⟨_, Subset.rfl, fun ht ↦ (h ht).elim⟩, fun ht ↦ (h ht).elim⟩
  · rwa [insert_eq_of_mem (hr (mem_range_self 0))]
  rwa [insert_eq_of_mem (hr (mem_range_self 0))]

theorem Tall.omits (h : Tall A) : Omits A := fun _ hp ↦ (h.controlled hp).misses.exists

theorem diagonal_runs : Runnable diagonalPlan := by
  refine ⟨tall_rows, ?_⟩
  intro α c a A ha hr hg had hc
  obtain ⟨Q, hg', hd', ht, he⟩ := choose_strip c a ha hr hg had
  obtain ⟨P, hg'', hd'', hs⟩ := choose_capture c a diagonalPlan hd'
    (fun hv ↦ fuse_tall_sequence (ha.insert _) hg' hv)
  obtain ⟨d, hd, hn, hf⟩ := choose_fresh c ((ha.insert _).insert _)
    (Tall.omits hg'') hd'' hc (target a)
  exact ⟨⟨d, Q, P⟩, hg'', hd'', hd, hn, hf, ht, he, hs⟩

end TopologyByExample.Alpha.CompactRamsey
