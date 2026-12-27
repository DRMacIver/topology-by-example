/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Lipschitz
public import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Data.Set.Finite.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Matching finite subsets with controlled slopes

A finite partial match with secant slopes strictly between one half
and two can be extended at any input using any dense set of outputs.
Writing the condition in terms of a residual gives open intervals
as the only constraints on a new assignment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

/-- Subtracting the midpoint slope gives a symmetric Lipschitz bound. -/
noncomputable def residual (p : ℝ × ℝ) : ℝ := p.2 - 5 / 4 * p.1

/-- Pairwise compatibility of graph points, allowing a repeated point. -/
def Fits (p q : ℝ × ℝ) : Prop :=
  p = q ∨ |residual p - residual q| < 3 / 4 * |p.1 - q.1|

variable {p q : ℝ × ℝ}

theorem Fits.symm (h : Fits p q) : Fits q p := by
  unfold Fits
  rw [eq_comm, abs_sub_comm, abs_sub_comm q.1]
  exact h

theorem Fits.swap (h : Fits p q) : Fits p.swap q.swap := by
  rcases h with rfl | h
  · exact Or.inl rfl
  right
  unfold residual at *
  simp only [Prod.fst_swap, Prod.snd_swap]
  rcases le_total p.1 q.1 with hp | hp
  · rw [abs_of_nonpos (sub_nonpos.mpr hp), abs_lt] at h
    have he : p.2 ≤ q.2 := by linarith
    rw [abs_of_nonpos (sub_nonpos.mpr he), abs_lt]
    constructor <;> linarith
  · rw [abs_of_nonneg (sub_nonneg.mpr hp), abs_lt] at h
    have he : q.2 ≤ p.2 := by linarith
    rw [abs_of_nonneg (sub_nonneg.mpr he), abs_lt]
    constructor <;> linarith

theorem Fits.left (h : Fits p q) (he : p.1 = q.1) : p = q := by
  rcases h with e | h
  · exact e
  rw [he, sub_self, abs_zero, mul_zero] at h
  exact (abs_nonneg _).not_gt h |>.elim

/-- A new input admits compatible outputs from any dense target set. -/
theorem interpolate {S : Set (ℝ × ℝ)} (hs : S.Finite)
    (hf : ∀ p ∈ S, ∀ q ∈ S, Fits p q) {E : Set ℝ} (hd : Dense E) (x : ℝ)
    (hx : ∀ p ∈ S, x ≠ p.1) : ∃ y ∈ E, ∀ p ∈ S, Fits (x, y) p := by
  rcases S.eq_empty_or_nonempty with rfl | hn
  · obtain ⟨y, hy⟩ := hd.nonempty
    exact ⟨y, hy, by simp⟩
  let L (p : ℝ × ℝ) := residual p - 3 / 4 * |x - p.1| + 5 / 4 * x
  let R (p : ℝ × ℝ) := residual p + 3 / 4 * |x - p.1| + 5 / 4 * x
  obtain ⟨p, hp, hl⟩ := exists_max_image S L hs hn
  obtain ⟨q, hq, hr⟩ := exists_min_image S R hs hn
  have hlt : L p < R q := by
    unfold L R
    rcases hf p hp q hq with rfl | h
    · linarith [abs_pos.mpr (sub_ne_zero.mpr (hx p hp))]
    · have ht := abs_sub_le p.1 x q.1
      rw [abs_sub_comm p.1 x] at ht
      linarith [(abs_lt.mp h).2]
  obtain ⟨y, ⟨ha, hb⟩, hy⟩ := hd.inter_open_nonempty (Ioo (L p) (R q))
    isOpen_Ioo (nonempty_Ioo.mpr hlt)
  refine ⟨y, hy, fun t ht ↦ Or.inr ?_⟩
  have ha' := (hl t ht).trans_lt ha
  have hb' := hb.trans_le (hr t ht)
  unfold L at ha'
  unfold R at hb'
  change |(y - 5 / 4 * x) - residual t| < 3 / 4 * |x - t.1|
  rw [abs_lt]
  constructor <;> linarith

end TopologyByExample.LeftDeletion
