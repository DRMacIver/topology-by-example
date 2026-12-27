/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailBasic

/-!
# Rounding coordinates up to a prescribed set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] [WellFoundedLT I]

theorem least_withTop {S : Set (WithTop I)} (h : S.Nonempty) : ∃ i, IsLeast S i := by
  let T : Set I := (↑) ⁻¹' S
  by_cases ht : T.Nonempty
  · refine ⟨↑(wellFounded_lt.min T ht), wellFounded_lt.min_mem T ht, ?_⟩
    intro i hi
    cases i with
    | top => exact le_top
    | coe a =>
      exact WithTop.coe_le_coe.mpr (le_of_not_gt (wellFounded_lt.not_lt_min T hi))
  have hs (i : WithTop I) (hi : i ∈ S) : i = ⊤ := by
    cases i with
    | top => rfl
    | coe a => exact (ht ⟨a, hi⟩).elim
  obtain ⟨i, hi⟩ := h
  exact ⟨i, hi, fun j hj ↦ (hs j hj).symm ▸ le_top⟩

variable (M : Set (WithTop I))

theorem above_exists (t : WithTop I) : ∃ i, IsLeast (Ici t ∩ insert ⊤ M) i :=
  least_withTop ⟨⊤, mem_Ici.mpr le_top, mem_insert _ _⟩

/-- Read the next coordinate of M, falling back to the endpoint. -/
def ceiling (t : WithTop I) := (above_exists M t).choose

theorem ceiling_spec (t : WithTop I) : IsLeast (Ici t ∩ insert ⊤ M) (ceiling M t) :=
  (above_exists M t).choose_spec

theorem ceiling_fixed {t : WithTop I} (h : t ∈ M) : ceiling M t = t :=
  le_antisymm ((ceiling_spec M t).2 ⟨mem_Ici.mpr le_rfl, Or.inr h⟩) (ceiling_spec M t).1.1

theorem ceiling_mono : Monotone (ceiling M) :=
  fun a b h ↦ (ceiling_spec M a).2
    ⟨h.trans (ceiling_spec M b).1.1, (ceiling_spec M b).1.2⟩

theorem ceiling_tail (a : I) : ceiling M ⁻¹' tail a ∈ tails I := by
  let S : Set I := {i | (a : WithTop I) ≤ ceiling M i}
  have hs : S.Nonempty := ⟨a, (ceiling_spec M a).1.1⟩
  let b := wellFounded_lt.min S hs
  refine ⟨b, ?_⟩
  ext i
  change (b : WithTop I) ≤ i ↔ (a : WithTop I) ≤ ceiling M i
  refine ⟨fun hi ↦ le_trans (show (a : WithTop I) ≤ ceiling M b from
    wellFounded_lt.min_mem S hs) (ceiling_mono M hi), ?_⟩
  intro hi
  cases i with
  | top => exact le_top
  | coe i => exact WithTop.coe_le_coe.mpr (le_of_not_gt (wellFounded_lt.not_lt_min S hi))

theorem ceiling_span (x : Space I) : ceiling M ⁻¹' x.val ∈ span (tails I) := by
  obtain ⟨L, he⟩ := x.mem
  rw [← he]
  clear he
  induction L with
  | nil => exact span_zero
  | cons t L ih =>
    obtain ⟨a, ha⟩ := t.mem
    rw [ThinBranch.add, ← ha, preimage_symmDiff]
    exact span_difference _ (span_contains (ceiling_tail M a)) _ ih

end TopologyByExample.OrdinalTail
