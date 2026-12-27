/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.PairAssignments
public import Mathlib.Data.Finset.Max

/-!
# Condensation of the ordinal record hierarchy

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record

variable {L : Type} [LinearOrder L] {s : Set L} {g : L → L} {d a : L}
    {f : Table L} {w : List (Record L)}

theorem shrink_of_bot (g : L → L) (h : ∀ x ∈ w, x.level = ⊥) :
    w.map (shrink g) = w := by
  suffices w.map (shrink g) = w.map id from this.trans (List.map_id _)
  apply List.map_congr_left
  intro x hx
  rw [of_bot x (h _ hx), shrink_base]
  rfl

variable [WellFoundedLT L]

theorem Compression.rel (h : Compression g s (Iio d)) (hf : Complete f)
    (he : EarlierElementary f s) (hw : Inside (support s) w) (j : ℕ)
    (ih : ∀ b ∈ s, (∃ x ∈ w, x.level = b) →
      Copy (shrink g) (view f (support s ∩ Iio (mark b))) (prior f (g b))) :
    atomic f j w ↔ atomic f j (w.map (shrink g)) := by
  by_cases h₀ : ∀ x ∈ w, x.level = ⊥
  · rw [shrink_of_bot g h₀]
  push Not at h₀
  obtain ⟨x, hx, hn⟩ := h₀
  obtain ⟨y, hy, hl⟩ := w.toFinset.exists_max_image level ⟨x, List.mem_toFinset.mpr hx⟩
  have hs := hw y (List.mem_toFinset.mp hy)
  simp only [List.mem_toFinset] at hy hl
  induction y using cases_record with
  | hb => exact (hn (le_bot_iff.mp (hl x hx))).elim
  | hm b k l hbl =>
    have hb := (make_mem_support.mp hs).1
    exact h.transfer hf he hb (ih b hb ⟨_, hy, rfl⟩) hw hl j

theorem Compression.prior_copy (h : Compression g s (Iio d)) (hf : Complete f)
    (he : EarlierElementary f s) (ha : a ∈ s) :
    Copy (shrink g) (view f (support s ∩ Iio (mark a))) (prior f (g a)) := by
  induction a using (wellFounded_lt (α := L)).induction with
  | h a ih =>
    refine ⟨h.records_below ha, fun c ↦ ⟨base_mem_support c, base_lt_mark c _⟩,
      shrink_base _, fun j v hv ↦ h.rel hf he (hv.mono inter_subset_left) j ?_⟩
    rintro b hb ⟨x, hx, heq⟩
    exact ih b (WithBot.coe_lt_coe.mp (heq.symm.trans_lt (lt_mark_iff.mp (hv x hx).2))) hb

/-- Compressing the ordinal coordinates preserves all atomic predicates,
including the universal query predicate and the comparisons of set values. -/
theorem Compression.condensation (h : Compression g s (Iio d)) (hf : Complete f)
    (he : EarlierElementary f s) :
    Copy (shrink g) (view f (support s)) (prior f d) :=
  ⟨h.records, base_mem_support, shrink_base _, fun j _ hv ↦ h.rel hf he hv j
    (fun _ hb _ ↦ h.prior_copy hf he hb)⟩

end TopologyByExample.Approachability
