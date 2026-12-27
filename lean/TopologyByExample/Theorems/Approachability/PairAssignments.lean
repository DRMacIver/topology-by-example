/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.PairLevels

/-!
# Transferring atomic formulas across a pair of levels

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record Expr

variable {L : Type} [LinearOrder L] {s : Set L} {g : L → L} {d a : L}
    {f : Table L} {w : List (Record L)}

theorem Compression.describe_list (h : Compression g s (Iio d)) (ha : a ∈ s)
    (hw : Inside (support s) w) (hl : ∀ x ∈ w, x.level ≤ a) :
    ∃ v, Inside (support s ∩ Iio (mark a)) v ∧
      DescribesList (pair g a) (v.map (pair (shrink g))) (w.map (pair (shrink g))) := by
  induction w with
  | nil => exact ⟨[], inside_nil _, described_nil⟩
  | cons x w ih =>
    obtain ⟨hx, hw⟩ := inside_cons.mp hw
    obtain ⟨p, hp, he⟩ := h.describe_pair ha hx (hl _ List.mem_cons_self)
    obtain ⟨v, hv, hv'⟩ := ih hw fun i hi ↦ hl i (List.mem_cons_of_mem _ hi)
    refine ⟨p ++ v, inside_append.mpr ⟨hp, hv⟩, ?_⟩
    rw [List.map_append, List.map_cons, described_cons]
    exact ⟨he.mono (List.subset_append_left _ _),
      fun y hy ↦ (hv' y hy).mono (List.subset_append_right _ _)⟩

/-- At each selected level the selected part of the earlier hierarchy
is elementary in that earlier hierarchy. -/
def EarlierElementary (f : Table L) (s : Set L) : Prop :=
  ∀ a ∈ s, ∀ q : Query, ∀ v, Inside (support s ∩ Iio (mark a)) v →
    (q.eval (prior f a) v ↔ q.eval (view f (support s ∩ Iio (mark a))) v)

theorem Compression.transfer [WellFoundedLT L] (h : Compression g s (Iio d))
    (hf : Complete f) (he : EarlierElementary f s) (ha : a ∈ s)
    (hc : Copy (shrink g) (view f (support s ∩ Iio (mark a))) (prior f (g a)))
    (hw : Inside (support s) w) (hl : ∀ x ∈ w, x.level ≤ a) (j : ℕ) :
    atomic f j w ↔ atomic f j (w.map (shrink g)) := by
  obtain ⟨v, hv, hd⟩ := h.describe_list ha hw hl
  obtain ⟨q, hq⟩ := hd.atomic_query hf j
  have h₀ := hq false
  have h₁ := hq true
  simp only [values_left, values_right] at h₀ h₁
  exact h₀.symm.trans ((he a ha q v hv).trans ((hc.eval q hv).trans h₁))

end TopologyByExample.Approachability
