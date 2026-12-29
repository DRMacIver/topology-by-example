/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Patch
import Mathlib.Tactic.Linarith

/-!
# Choosing the two protected boxes

A whole middle arc and the other fixed points have positive gaps
from the endpoints. Choose a common radius smaller than both gaps
and shorter than the two intervals of existing agreement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}

/-- Parameters of two boxes with matching collars extending beyond them. -/
structure Room (f : X ≃ₜ X) (e : Space n → X) (F : Set (Space n)) (r d : ℝ) : Prop where
  /-- Both boxes have interior. -/
  pos : 0 < r
  /-- The collars extend beyond the boxes. -/
  lt : r < d
  /-- The middle interval is nonempty. -/
  small : d < 1 / 4
  /-- Neither box meets another fixed point. -/
  clear : ∀ p ∈ F, r < dist p (0, 0, 0) ∧ r < dist p (1, 0, 0)
  /-- On both collars the image arc agrees with the target. -/
  collar : ∀ s ∈ collars d, f (e (s, 0, 0)) = e (s, tent s, 0)
  /-- The entire intervening portion is in the matching patch. -/
  middle : ∀ s ∈ Icc d (1 - d), f (e (s, 0, 0)) ∈ e '' boxPatch F r

private theorem box_gap (he : IsOpenEmbedding e) {C : Set X} (hc : IsClosed C)
    (hx : e (0, 0, 0) ∉ C) (hy : e (1, 0, 0) ∉ C) {d : ℝ} (hd : 0 < d) :
    ∃ r, 0 < r ∧ r < d ∧ ∀ p, e p ∈ C → r < dist p (0, 0, 0) ∧ r < dist p (1, 0, 0) := by
  have ho := hc.isOpen_compl.preimage he.continuous
  obtain ⟨u, hu, hu'⟩ := nhds_basis_closedBall.mem_iff.mp (ho.mem_nhds hx)
  obtain ⟨v, hv, hv'⟩ := nhds_basis_closedBall.mem_iff.mp (ho.mem_nhds hy)
  refine ⟨min (d / 2) (min u v), lt_min (half_pos hd) (lt_min hu hv),
    (min_le_left _ _).trans_lt (half_lt_self hd), fun p hp ↦ ?_⟩
  exact ⟨(min_le_right _ _).trans_lt ((min_le_left _ _).trans_lt <|
    lt_of_not_ge fun h ↦ hu' (mem_closedBall.mpr h) hp),
    (min_le_right _ _).trans_lt ((min_le_right _ _).trans_lt <|
      lt_of_not_ge fun h ↦ hv' (mem_closedBall.mpr h) hp)⟩

theorem Ready.room (h : Ready f e F) (ha : Separated f e) :
    ∃ r d, Room f e F r d := by
  obtain ⟨d, hd, hd', hc⟩ := h.collar
  let C := e '' F ∪ lower (f ∘ e) '' Icc d (1 - d)
  have hC : IsClosed C := (h.finite.image e).isClosed.union
    (isCompact_Icc.image (continuous_lower (f.isOpenEmbedding.comp h.chart))).isClosed
  have hi {s : ℝ} (hs : s ∈ Icc d (1 - d)) : s ∈ Ioo (0 : ℝ) 1 :=
    ⟨hd.trans_le hs.1, hs.2.trans_lt (by linarith)⟩
  have hn (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : e (t, 0, 0) ∉ C := by
    rintro (h' | ⟨s, hs, he⟩)
    · exact h.free_bottom ht (h.chart.injective.mem_set_image.mp h')
    exact ha s (hi hs) t ht he
  obtain ⟨r, hr, hr', hgap⟩ :=
    box_gap h.chart hC (hn 0 ⟨le_rfl, zero_le_one⟩) (hn 1 ⟨zero_le_one, le_rfl⟩) hd
  refine ⟨r, d, hr, hr', hd', fun p hp ↦ hgap _ (.inl (mem_image_of_mem _ hp)),
    hc, fun s hs ↦ ?_⟩
  obtain ⟨p, hp⟩ := h.mapped s (Ioo_subset_Icc_self (hi hs))
  refine ⟨p, mem_boxPatch.mpr ⟨?_, (h.off_fixed (hi hs) hp.symm).1,
    hgap _ (.inr ⟨s, hs, hp.symm⟩)⟩, hp⟩
  rintro ⟨t, ht, ht'⟩
  exact ha s (hi hs) t ht (hp.symm.trans (congrArg e ht'.symm))

variable {r d : ℝ}

theorem Room.inside (a : Room f e F r d) (h : Ready f e F)
    {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    f (e (s, 0, 0)) ∈ e '' boxPatch F r ↔ s ∈ Ioo r (1 - r) := by
  by_cases hc : s ∈ collars d
  · rw [a.collar _ hc, h.top_allowed a.pos hs]
  rw [mem_collars hs, not_or, not_le, not_le] at hc
  exact iff_of_true (a.middle s ⟨hc.1.le, hc.2.le⟩)
    ⟨a.lt.trans hc.1, hc.2.trans (sub_lt_sub_left a.lt 1)⟩

theorem Room.coincide (a : Room f e F r d) (s : I)
    (hs : (s : ℝ) ∉ Ioo r (1 - r)) : f (bottom e s) = upper e tent s := by
  apply a.collar
  rw [mem_collars s.property]
  rcases le_or_gt s.val r with hl | hl
  · exact .inl (hl.trans a.lt.le)
  exact .inr ((sub_lt_sub_left a.lt _).le.trans (le_of_not_gt fun h ↦ hs ⟨hl, h⟩))

end TopologyByExample.FixedPointIndex.Cancellation
