/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Interval
public import TopologyByExample.Theorems.HalfLineBridges.Bend

/-!
# Extending increasing changes of coordinates by the identity

A closed subinterval inside an open chart lets us move one
interior point to any other by a homeomorphism of the ambient
space fixing everything outside the interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bends

open SmallArcs

variable {Y : Type*} [TopologicalSpace Y] {f : ℝ → Y}
    {a b c d : ℝ} (hf : IsOpenEmbedding f) (hk : IsClosed (f '' Icc a b))

theorem maps (e : ℝ ≃o ℝ) (ha : e a = a) (hb : e b = b) {t : ℝ} (ht : t ∈ Icc a b) :
    e t ∈ Icc a b :=
  ⟨ha.symm.trans_le (e.monotone ht.1), (e.monotone ht.2).trans_eq hb⟩

include hf in
theorem paste_inverse (e : ℝ ≃o ℝ) (ha : e a = a) (hb : e b = b) :
    LeftInverse (paste f a b (f ∘ e.symm) id) (paste f a b (f ∘ e) id) := by
  intro y
  by_cases hy : y ∈ f '' Icc a b
  · obtain ⟨t, ht, rfl⟩ := hy
    rw [paste_at hf _ _ ht, comp_apply, paste_at hf _ _ (maps e ha hb ht),
      comp_apply, OrderIso.symm_apply_apply]
  rw [paste_outside _ _ hy, id_eq, paste_outside _ _ hy]
  rfl

/-- Apply an order automorphism within the closed interval of the chart. -/
def move (hf : IsOpenEmbedding f) (hk : IsClosed (f '' Icc a b)) (e : ℝ ≃o ℝ)
    (ha : e a = a) (hb : e b = b) : Y ≃ₜ Y where
  toFun := paste f a b (f ∘ e) id
  invFun := paste f a b (f ∘ e.symm) id
  left_inv := paste_inverse hf e ha hb
  right_inv := paste_inverse hf e.symm (e.symm_apply_eq.mpr ha.symm)
    (e.symm_apply_eq.mpr hb.symm)
  continuous_toFun := paste_continuous hf hk (hf.continuous.comp e.toHomeomorph.continuous)
    continuous_id (congrArg f ha) (congrArg f hb)
  continuous_invFun :=
    paste_continuous hf hk (hf.continuous.comp e.symm.toHomeomorph.continuous) continuous_id
      (congrArg f (e.symm_apply_eq.mpr ha.symm)) (congrArg f (e.symm_apply_eq.mpr hb.symm))

theorem move_at (e : ℝ ≃o ℝ) (ha : e a = a) (hb : e b = b) {t : ℝ} (ht : t ∈ Icc a b) :
    move hf hk e ha hb (f t) = f (e t) := paste_at hf (f ∘ e) id ht

theorem move_outside (e : ℝ ≃o ℝ) (ha : e a = a) (hb : e b = b) {y : Y}
    (hy : y ∉ f '' Icc a b) : move hf hk e ha hb y = y := paste_outside _ id hy

/-- A motion of the chart carrying c to d. -/
def slide (hf : IsOpenEmbedding f) (hk : IsClosed (f '' Icc a b))
    (hc : c ∈ Ioo a b) (hd : d ∈ Ioo a b) :=
  move hf hk (bend hc hd) (at_left _ _) (at_right _ _)

theorem slide_at (hc : c ∈ Ioo a b) (hd : d ∈ Ioo a b) :
    slide hf hk hc hd (f c) = f d := by
  rw [slide, move_at _ _ _ _ _ (Ioo_subset_Icc_self hc), at_point]

theorem slide_outside (hc : c ∈ Ioo a b) (hd : d ∈ Ioo a b) {y : Y}
    (hy : y ∉ f '' Icc a b) : slide hf hk hc hd y = y :=
  move_outside _ _ _ _ _ hy

end Bends

end TopologyByExample.HalfLineBridges
