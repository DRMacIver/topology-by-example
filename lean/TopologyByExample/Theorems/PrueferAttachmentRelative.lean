/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachmentCharts
public import Mathlib.Topology.Order.IntermediateValue

/-!
# A localized relative slit homeomorphism

A continuous triangular map with strictly increasing vertical coordinates is
open. This gives a direct proof of continuity of the inverse for a slit-opening
map which fixes the lower half-plane and is eventually the identity on every
vertical line outside the zero set of its coefficient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

/-- A continuous triangular map with strictly increasing vertical fibres is open. -/
theorem isOpenMap_triangular (φ : ℝ × ℝ → ℝ) (hφ : Continuous φ)
    (hmono : ∀ x, StrictMono fun y ↦ φ (x, y)) :
    IsOpenMap (fun p : ℝ × ℝ ↦ (p.1, φ p)) := by
  intro U hU
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨p, hp, rfl⟩
  obtain ⟨u, v, hu, hv, hpu, hpv, huv⟩ := isOpen_prod_iff.mp hU p.1 p.2 hp
  obtain ⟨a, b, hab, habv⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hv.mem_nhds hpv)
  let V : Set (ℝ × ℝ) := {q | q.1 ∈ u ∧ φ (q.1, a) < q.2 ∧ q.2 < φ (q.1, b)}
  have hV : IsOpen V := by
    exact (hu.preimage continuous_fst).inter
      ((isOpen_lt (hφ.comp (continuous_fst.prodMk continuous_const)) continuous_snd).inter
        (isOpen_lt continuous_snd (hφ.comp (continuous_fst.prodMk continuous_const))))
  have hpV : (p.1, φ p) ∈ V := ⟨hpu, hmono p.1 hab.1, hmono p.1 hab.2⟩
  apply mem_of_superset (hV.mem_nhds hpV)
  rintro q ⟨hqu, hqa, hqb⟩
  obtain ⟨y, hy, heq⟩ := intermediate_value_Ioo (hab.1.trans hab.2).le
    (hφ.comp (continuous_const.prodMk continuous_id)).continuousOn ⟨hqa, hqb⟩
  exact ⟨(q.1, y), huv ⟨hqu, habv hy⟩, Prod.ext rfl heq⟩

/-- The untruncated vertical coordinate used to open the slit. -/
def relativeCore (a y : ℝ) : ℝ :=
  y / (1 + max y 0) + a * (max y 0) ^ 2

/-- Truncation makes the slit-opening map the identity away from its central end. -/
def relativeHeight (a y : ℝ) : ℝ := min y (relativeCore a y)

/-- The relative slit height is jointly continuous in its coefficient and height. -/
theorem continuous_relativeHeight :
    Continuous (fun p : ℝ × ℝ ↦ relativeHeight p.1 p.2) := by
  unfold relativeHeight relativeCore
  apply continuous_snd.min
  apply Continuous.add
  · exact continuous_snd.div (continuous_const.add (continuous_snd.max continuous_const))
      (fun p ↦ ne_of_gt (by linarith [le_max_right p.2 0]))
  · fun_prop

/-- The untruncated coordinate fixes all nonpositive heights. -/
theorem relativeCore_of_nonpos (a : ℝ) {y : ℝ} (hy : y ≤ 0) : relativeCore a y = y := by
  simp [relativeCore, max_eq_right hy]

/-- The localized coordinate fixes the lower half-plane pointwise. -/
theorem relativeHeight_of_nonpos (a : ℝ) {y : ℝ} (hy : y ≤ 0) :
    relativeHeight a y = y := by simp [relativeHeight, relativeCore_of_nonpos a hy]

/-- A nonnegative coefficient gives a strictly increasing untruncated height. -/
theorem strictMono_relativeCore {a : ℝ} (ha : 0 ≤ a) : StrictMono (relativeCore a) := by
  intro y z hyz
  by_cases hz : z ≤ 0
  · rw [relativeCore_of_nonpos a (hyz.le.trans hz), relativeCore_of_nonpos a hz]
    exact hyz
  · have hzpos : 0 < z := lt_of_not_ge hz
    by_cases hy : y ≤ 0
    · rw [relativeCore_of_nonpos a hy]
      have hf : 0 < z / (1 + z) := div_pos hzpos (by linarith)
      have hg : 0 ≤ a * z ^ 2 := mul_nonneg ha (sq_nonneg z)
      simp only [relativeCore, max_eq_left hzpos.le]
      linarith
    · have hypos : 0 < y := lt_of_not_ge hy
      have hf : y / (1 + y) < z / (1 + z) := by
        rw [div_lt_div_iff₀ (by linarith : 0 < 1 + y) (by linarith : 0 < 1 + z)]
        nlinarith
      have hg : a * y ^ 2 ≤ a * z ^ 2 := by gcongr
      simpa only [relativeCore, max_eq_left hypos.le, max_eq_left hzpos.le] using
        add_lt_add_of_lt_of_le hf hg

/-- The localized vertical map is strictly increasing. -/
theorem strictMono_relativeHeight {a : ℝ} (ha : 0 ≤ a) : StrictMono (relativeHeight a) := by
  intro y z hyz
  exact lt_min ((min_le_left _ _).trans_lt hyz)
    ((min_le_right _ _).trans_lt (strictMono_relativeCore ha hyz))

/-- At coefficient zero the positive half-line is compressed below height one. -/
theorem relativeHeight_zero_coefficient (y : ℝ) :
    relativeHeight 0 y = y / (1 + max y 0) := by
  simp only [relativeHeight, relativeCore, zero_mul, add_zero]
  apply min_eq_right
  by_cases hy : y ≤ 0
  · simp [max_eq_right hy]
  · have hypos : 0 < y := lt_of_not_ge hy
    rw [max_eq_left hypos.le, div_le_iff₀ (by linarith : 0 < 1 + y)]
    nlinarith [sq_nonneg y]

/-- Every image height on a zero-coefficient line is strictly below one. -/
theorem relativeHeight_zero_lt_one (y : ℝ) : relativeHeight 0 y < 1 := by
  rw [relativeHeight_zero_coefficient]
  by_cases hy : y ≤ 0
  · simp only [max_eq_right hy, add_zero, div_one]
    linarith
  · rw [max_eq_left (le_of_not_ge hy), div_lt_one (by linarith : 0 < 1 + y)]
    linarith

/-- Every sufficiently high point on a positive-coefficient vertical line is fixed. -/
theorem relativeHeight_of_large {a y : ℝ} (hy : 0 ≤ y) (hay : 1 ≤ a * y) :
    relativeHeight a y = y := by
  apply min_eq_left
  have hf : 0 ≤ y / (1 + y) := div_nonneg hy (by linarith)
  have hg : y ≤ a * y ^ 2 := by nlinarith [mul_le_mul_of_nonneg_right hay hy]
  simp only [relativeCore, max_eq_left hy]
  linarith

/-- Positive coefficients give surjective vertical maps. -/
theorem surjective_relativeHeight {a : ℝ} (ha : 0 < a) :
    Function.Surjective (relativeHeight a) := by
  intro v
  by_cases hv : v ≤ 0
  · exact ⟨v, relativeHeight_of_nonpos a hv⟩
  · have hvpos : 0 < v := lt_of_not_ge hv
    let b := max v (1 / a)
    have hb : 0 ≤ b := hvpos.le.trans (le_max_left _ _)
    have hab : 1 ≤ a * b := by
      have := mul_le_mul_of_nonneg_left (le_max_right v (1 / a)) ha.le
      simpa [b, ha.ne'] using this
    have hbfix := relativeHeight_of_large hb hab
    obtain ⟨y, _, hy⟩ := intermediate_value_Icc hb
      (continuous_relativeHeight.comp (continuous_const.prodMk continuous_id)).continuousOn
      (show v ∈ Icc (relativeHeight a 0) (relativeHeight a b) from by
        rw [relativeHeight_of_nonpos a le_rfl, hbfix]
        exact ⟨hvpos.le, le_max_left _ _⟩)
    exact ⟨y, hy⟩

/-- The zero-coefficient map covers exactly the open lower half-line. -/
theorem exists_relativeHeight_zero {v : ℝ} (hv : v < 1) :
    ∃ y : ℝ, relativeHeight 0 y = v := by
  by_cases hv0 : v ≤ 0
  · exact ⟨v, relativeHeight_of_nonpos 0 hv0⟩
  · have hvpos : 0 < v := lt_of_not_ge hv0
    let y := v / (1 - v)
    have hy : 0 < y := div_pos hvpos (sub_pos.mpr hv)
    refine ⟨y, ?_⟩
    rw [relativeHeight_zero_coefficient, max_eq_left hy.le]
    dsimp [y]
    field_simp
    ring

/-- The target of the slit map for a nonnegative coefficient function. -/
def RelativeTarget (c : ℝ → ℝ) : Set (ℝ × ℝ) := {p | 0 < c p.1 ∨ p.2 < 1}

/-- The explicit relative slit map before restricting its range. -/
def relativeMap (c : ℝ → ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  (p.1, relativeHeight (c p.1) p.2)

/-- The explicit map takes values in the stated slit domain. -/
theorem relativeMap_mem (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x) (p : ℝ × ℝ) :
    relativeMap c p ∈ RelativeTarget c := by
  rcases (hc p.1).eq_or_lt with h | h
  · exact Or.inr (by simpa [relativeMap, h.symm] using relativeHeight_zero_lt_one p.2)
  · exact Or.inl h

/-- The relative slit map is injective. -/
theorem relativeMap_injective (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x) :
    Function.Injective (relativeMap c) := by
  intro p q hpq
  have hx : p.1 = q.1 := by simpa only [relativeMap] using congrArg Prod.fst hpq
  have hy := congrArg Prod.snd hpq
  change relativeHeight (c p.1) p.2 = relativeHeight (c q.1) q.2 at hy
  rw [← hx] at hy
  exact Prod.ext hx ((strictMono_relativeHeight (hc p.1)).injective hy)

/-- Every point of the stated slit domain occurs. -/
theorem relativeMap_surjective (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x) :
    SurjOn (relativeMap c) univ (RelativeTarget c) := by
  intro p hp
  obtain ⟨y, hy⟩ : ∃ y, relativeHeight (c p.1) y = p.2 := by
    rcases (hc p.1).eq_or_lt with h | h
    · have hp' : p.2 < 1 := hp.resolve_left (not_lt.mpr (by linarith))
      simpa only [h.symm] using exists_relativeHeight_zero hp'
    · exact surjective_relativeHeight h p.2
  exact ⟨(p.1, y), mem_univ _, Prod.ext rfl hy⟩

/-- The relative slit map is an actual homeomorphism onto its open target. -/
def relativeHomeomorph (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) :
    (ℝ × ℝ) ≃ₜ RelativeTarget c := by
  let f : (ℝ × ℝ) → RelativeTarget c := fun p ↦ ⟨relativeMap c p, relativeMap_mem c hc p⟩
  have hinj : Function.Injective f := fun _ _ h ↦
    relativeMap_injective c hc (congrArg Subtype.val h)
  have hsurj : Function.Surjective f := by
    intro p
    obtain ⟨q, _, hq⟩ := relativeMap_surjective c hc p.property
    exact ⟨q, Subtype.ext hq⟩
  have hheight : Continuous (fun p : ℝ × ℝ ↦ relativeHeight (c p.1) p.2) :=
    continuous_relativeHeight.comp ((hcont.comp continuous_fst).prodMk continuous_snd)
  apply (Equiv.ofBijective f ⟨hinj, hsurj⟩).toHomeomorphOfContinuousOpen
  · exact (continuous_fst.prodMk hheight).subtype_mk _
  · exact (isOpenMap_triangular _ hheight (fun x ↦ strictMono_relativeHeight (hc x))).subtype_mk _

end TopologyByExample.PrueferAttachment
