/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofCones.ListTowerSpace
public import TopologyByExample.Theorems.LindelofCones.Tower

/-!
# A compact space with a small measure

A tower `K` of closed sets defines the compact space of all points `y` such that `y ∈ K a`
whenever `y a = true`. For each `a` the points with `y a = true` form a clopen set. These sets are
distinct, not empty, point-countable, and separate the points.

A tower is also a tower in the sense of `ListTower`, so the space is hereditarily Lindelöf. The
clopen sets have finite selections since small open sets are avoided by almost all sets `K a`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology MeasureTheory Filter TopologicalSpace
open scoped ENNReal

namespace TopologyByExample.ConeSpaces

open CardinalCharacteristics

variable {K : OmegaOne → Set Pt}

namespace Tower

variable (h : Tower K)
include h

/-- The sets of a tower meet each closed set which depends on countably many coordinates in sets
with positive measure on all nonempty relatively open subsets, with countably many exceptions. -/
theorem listTower : ListTower K where
  closed := h.closed
  det := h.det
  ne_zero := h.ne_zero
  pos b F hF hFd := by
    have hbc := OmegaOne.countable_Iio b
    obtain ⟨L, hLm, hLc, hL⟩ := exists_exhaustion hbc hF.isOpen_compl hFd.compl
    have hm := measurableSet_of_isOpen hbc hF.isOpen_compl hFd.compl
    have ht : Tendsto (fun k ↦ mass K (Fᶜ \ L k)) atTop (𝓝 0) := by
      have := tendsto_measure_iInter_atTop (μ := mass K) (s := fun k ↦ Fᶜ \ L k)
        (fun k ↦ (hm.diff (measurableSet_of_mem_clop (hLc k))).nullMeasurableSet)
        (fun i j hij ↦ sdiff_subset_sdiff_right (hLm hij)) ⟨0, measure_ne_top _ _⟩
      rwa [← sdiff_iUnion, hL, Set.sdiff_self, measure_empty] at this
    obtain ⟨a', ha'⟩ := h.avoid b (fun k ↦ Fᶜ \ L k)
      (fun k ↦ hF.isOpen_compl.sdiff (isClopen_of_mem_clop (hLc k)).isClosed)
      (fun k ↦ hFd.compl.diff (Clop.det (hLc k))) ht
    refine ⟨max a' b, fun a ha c hc hne ↦ ?_⟩
    obtain ⟨k, hk⟩ := ha' a ((le_max_left _ _).trans ha)
    have he : c ∩ K a ∩ F = c ∩ (L k)ᶜ ∩ K a := by
      ext x
      refine ⟨fun hx ↦ ⟨⟨hx.1.1, fun hxL ↦ ?_⟩, hx.1.2⟩, fun hx ↦ ⟨⟨hx.1.1, hx.2⟩, ?_⟩⟩
      · exact (hL.subset (mem_iUnion.2 ⟨k, hxL⟩)) hx.2
      · by_contra hxF
        exact disjoint_left.1 hk hx.2 ⟨hxF, hx.1.2⟩
    rw [he] at hne ⊢
    exact h.support a _ (Clop.inter hc (Clop.mono (Iio_subset_Iio ((le_max_right _ _).trans ha))
      (Clop.compl (hLc k)))) hne

/-- The cones of a tower have finite selections. -/
theorem finiteSelections : FiniteSelections (cone K) := by
  intro D
  obtain ⟨e, f, hf⟩ := h.listTower.isConeSpace.exists_enums D
  let L (n m : ℕ) : Set Pt := ⋃ i ∈ Iic m, {x | x (e n i) = true}
  have hLo (n m : ℕ) : IsClopen (L n m) :=
    (finite_Iic m).isClopen_biUnion fun i _ ↦ isClopen_true _
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range fun p : ℕ × ℕ ↦ e p.1 p.2)
  have hdt (n i : ℕ) : Det (Iio (Order.succ b)) {x : Pt | x (e n i) = true} := fun x z hxz hx ↦
    (hxz _ (Order.lt_succ_of_le (hb ⟨(n, i), rfl⟩))).symm.trans hx
  have hLd (n m : ℕ) : Det (Iio (Order.succ b)) (L n m) := .iUnion fun i ↦ .iUnion fun _ ↦ hdt n i
  let O (n : ℕ) : Set Pt := ⋃ m, L n m
  have hOo (n : ℕ) : IsOpen (O n) := isOpen_iUnion fun m ↦ (hLo n m).isOpen
  have hOd (n : ℕ) : Det (Iio (Order.succ b)) (O n) := .iUnion (hLd n)
  have hbc := OmegaOne.countable_Iio (Order.succ b)
  obtain ⟨ε, hε, hε1⟩ := ENNReal.exists_pos_sum_of_countable' one_ne_zero ℕ
  have hg (n : ℕ) : ∃ m, mass K (O n \ L n m) < ε n := by
    have := tendsto_measure_iInter_atTop (μ := mass K) (s := fun m ↦ O n \ L n m)
      (fun m ↦ ((measurableSet_of_isOpen hbc (hOo n) (hOd n)).diff
        (measurableSet_of_isOpen hbc (hLo n m).isOpen (hLd n m))).nullMeasurableSet)
      (fun i j hij ↦ sdiff_subset_sdiff_right (biUnion_subset_biUnion_left (Iic_subset_Iic.2 hij)))
      ⟨0, measure_ne_top _ _⟩
    rw [← sdiff_iUnion, Set.sdiff_self, measure_empty] at this
    exact (this.eventually_lt_const (hε n)).exists
  choose g hg using hg
  let U (k : ℕ) : Set Pt := ⋃ n, O (n + k) \ L (n + k) (g (n + k))
  obtain ⟨a', ha'⟩ := h.avoid (Order.succ b) U
    (fun k ↦ isOpen_iUnion fun n ↦ (hOo _).sdiff (hLo _ _).isClosed)
    (fun k ↦ .iUnion fun n ↦ (hOd _).diff (hLd _ _))
    (tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      (ENNReal.tendsto_sum_nat_add ε (hε1.trans ENNReal.one_lt_top).ne) (fun _ ↦ zero_le)
      fun k ↦ (measure_iUnion_le _).trans (tsum_le_tsum fun n ↦ (hg _).le))
  obtain ⟨G, hG⟩ := isEventuallyBounded_of_countable
    (((OmegaOne.countable_Iio a').image f).insert g)
  refine IsConeSpace.exists_finiteSelections e G fun a ↦ ?_
  rcases lt_or_ge a a' with ha | ha
  · obtain ⟨k, hk⟩ := eventually_atTop.1 (hG (f a) (Or.inr (mem_image_of_mem f ha)))
    exact ⟨k, fun n hn hD ↦ ⟨(hf a n hD).1, (hf a n hD).2.trans
      (biUnion_subset_biUnion_left fun i hi ↦ le_trans hi (hk n hn))⟩⟩
  · obtain ⟨k, hk⟩ := eventually_atTop.1 (hG g (Or.inl rfl))
    obtain ⟨l, hl⟩ := ha' a ha
    refine ⟨max k l, fun n hn hD ↦ ⟨(hf a n hD).1, fun y hy ↦ ?_⟩⟩
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 ((hf a n hD).2 hy)
    have hyL : y.val ∈ L n (g n) := by
      by_contra hyL
      refine disjoint_left.1 hl (y.property a hy) (mem_iUnion.2 ⟨n - l, ?_⟩)
      rw [Nat.sub_add_cancel ((le_max_right _ _).trans hn)]
      exact ⟨mem_iUnion.2 ⟨_, mem_iUnion₂.2 ⟨i, hi, hyi⟩⟩, hyL⟩
    obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 hyL
    exact mem_iUnion₂.2 ⟨j, le_trans hj (hk n ((le_max_left _ _).trans hn)), hyj⟩

end Tower

/-- If small open sets are captured by `ℵ₁` sequences, then there are Lindelöf cones with finite
selections. -/
theorem SmallCovers.strongLindelofCones (h : SmallCovers) : StrongLindelofCones := by
  obtain ⟨K, hK⟩ := h.exists_tower
  exact ⟨Twisted K, inferInstance, cone K, _, hK.listTower.isConeSpace, hK.finiteSelections⟩

end TopologyByExample.ConeSpaces
