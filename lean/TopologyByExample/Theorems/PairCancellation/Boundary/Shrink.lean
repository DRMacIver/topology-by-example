/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Strip

/-!
# Trimming a panel near its far edge

A new edge inside the panel can be confined to any prescribed
neighbourhood of the far edge and left at the original height
near the two ends. All active fibres are then strictly interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Boundary

open Crossing Metric

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {a b : ℝ}
  {l : ℝ → ℝ} {U : Set X}

private theorem collars (hab : a < b) (hl : Continuous l) (ha : l a = 0)
    (hb : l b = 0) {δ : ℝ} (hδ : 0 < δ) :
    ∃ c d : ℝ, a < c ∧ c < d ∧ d < b ∧
      ∀ s ∈ Icc a b, s ∉ Ioo c d → l s ≤ δ := by
  have ho := isOpen_lt hl (continuous_const (y := δ))
  obtain ⟨u, hu, h₁⟩ := exists_Ico_subset_of_mem_nhds
    (ho.mem_nhds (show l a < δ by rwa [ha])) ⟨b, hab⟩
  obtain ⟨v, hv, h₂⟩ := exists_Ioc_subset_of_mem_nhds
    (ho.mem_nhds (show l b < δ by rwa [hb])) ⟨a, hab⟩
  obtain ⟨c, hc, hc'⟩ := exists_between (lt_min hu hab)
  obtain ⟨d, hd, hd'⟩ := exists_between (max_lt (lt_min_iff.mp hc').2 hv)
  refine ⟨c, d, hc, (max_lt_iff.mp hd).1, hd', fun s hs hn ↦ ?_⟩
  rcases le_or_gt s c with h | h
  · exact (show l s < δ from h₁ ⟨hs.1, h.trans_lt (lt_min_iff.mp hc').1⟩).le
  have hd'' : d ≤ s := le_of_not_gt fun ht ↦ hn ⟨h, ht⟩
  exact (show l s < δ from h₂ ⟨(max_lt_iff.mp hd).2.trans_le hd'', hs.2⟩).le

/-- A height strictly below the upper edge on a closed inner
interval and equal to zero on both exterior collars. -/
theorem shrink (he : Continuous e) (hab : a < b) (hl : Continuous l)
    (h : Heights a b 0 l) (hp : ∀ s ∈ Ioo a b, 0 < l s)
    (hu : IsOpen U) (hs : ∀ s ∈ Icc a b, e (s, 0, l s) ∈ U) :
    ∃ (c d : ℝ) (r : ℝ → ℝ), Heights c d 0 r ∧ Icc c d ⊆ Ioo a b ∧
      (∀ s ∈ Icc c d, r s < l s) ∧
      (∀ s ∈ Icc a b, s ∉ Ioo c d → r s = 0) ∧
      ∀ s ∈ Icc a b, e (s, 0, r s) ∈ U := by
  let j (p : ℝ × ℝ) := e (p.1, 0, l p.1 - p.2)
  have hj : Continuous j := by unfold j; fun_prop
  have hsub : Icc a b ×ˢ ({0} : Set ℝ) ⊆ j ⁻¹' U := by
    rintro ⟨s, z⟩ ⟨ht, hz⟩
    obtain rfl : z = 0 := hz
    change e (s, 0, l s - 0) ∈ U
    rw [sub_zero]
    exact hs s ht
  obtain ⟨A, B, _, hB, hA, hz, hmem⟩ :=
    generalized_tube_lemma isCompact_Icc isCompact_singleton (hu.preimage hj) hsub
  obtain ⟨δ, hδ, hδ'⟩ := nhds_basis_closedBall.mem_iff.mp (hB.mem_nhds (hz rfl))
  obtain ⟨c, d, hc, hcd, hd, hlow⟩ := collars hab hl h.left.symm h.right.symm hδ
  let r (s : ℝ) := max 0 (l s - δ)
  have hr (s : ℝ) (ht : s ∈ Icc a b) (hn : s ∉ Ioo c d) : r s = 0 :=
    max_eq_left (sub_nonpos.mpr (hlow s ht hn))
  have hi : Icc c d ⊆ Ioo a b :=
    fun _ hx ↦ ⟨hc.trans_le hx.1, hx.2.trans_lt hd⟩
  have hr' : Continuous r := by unfold r; fun_prop
  refine ⟨c, d, r, ⟨hcd.le, continuousOn_const, hr'.continuousOn,
    fun _ _ ↦ le_max_left _ _, ?_, ?_⟩, hi, ?_, hr, ?_⟩
  · exact (hr c ⟨hc.le, (hcd.trans hd).le⟩ fun hx ↦ (lt_irrefl c) hx.1).symm
  · exact (hr d ⟨(hc.trans hcd).le, hd.le⟩ fun hx ↦ (lt_irrefl d) hx.2).symm
  · exact fun s ht ↦ max_lt (hp s (hi ht)) (sub_lt_self _ hδ)
  intro s ht
  have hr0 : r s ≤ l s :=
    max_le (h.order s ht) (sub_le_self _ hδ.le)
  have hrδ : l s - r s ≤ δ :=
    sub_le_comm.mp (le_max_right _ _)
  have hδs : l s - r s ∈ B :=
    hδ' (mem_closedBall_zero_iff.mpr (by
      rwa [Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr hr0)]))
  have hx : e (s, 0, l s - (l s - r s)) ∈ U := hmem (a := (s, l s - r s)) ⟨hA ht, hδs⟩
  rwa [sub_sub_cancel] at hx

end Boundary

end TopologyByExample.FixedPointIndex.Cancellation.Three
