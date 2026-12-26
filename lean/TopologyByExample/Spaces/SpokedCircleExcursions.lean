/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.LocalExtr
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# Local extremal values and paths with two turns

On a second-countable space, a real function has only countably many
local extremal values. At an interior extremum of a composite along a
real path, either the inner function turns or the outer function has a
local extremum. We apply this to a path whose two turns have heights
differing by one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

/-- Every real-valued function on a second-countable space has at most
countably many local extremal values. -/
theorem countable_localExtremalValues {T : Type*} [TopologicalSpace T]
    [SecondCountableTopology T] (g : T → ℝ) : (g '' {x | IsLocalExtr g x}).Countable := by
  have hB := countable_countableBasis T
  refine ((hB.image fun U ↦ sInf (g '' U)).union
    (hB.image fun U ↦ sSup (g '' U))).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  rcases hx with h | h
  · obtain ⟨U, hu, hxu, hsub⟩ := (isBasis_countableBasis T).mem_nhds_iff.mp
      (show {t | g x ≤ g t} ∈ 𝓝 x from h)
    have hl : IsLeast (g '' U) (g x) := ⟨mem_image_of_mem _ hxu, by
      rintro _ ⟨t, ht, rfl⟩
      exact hsub ht⟩
    exact Or.inl ⟨U, hu, hl.csInf_eq⟩
  · obtain ⟨U, hu, hxu, hsub⟩ := (isBasis_countableBasis T).mem_nhds_iff.mp
      (show {t | g t ≤ g x} ∈ 𝓝 x from h)
    have hl : IsGreatest (g '' U) (g x) := ⟨mem_image_of_mem _ hxu, by
      rintro _ ⟨t, ht, rfl⟩
      exact hsub ht⟩
    exact Or.inr ⟨U, hu, hl.csSup_eq⟩

/-- A real path which has no extremum at an interior parameter maps every
neighbourhood of that parameter onto a neighbourhood of its value. -/
theorem nhds_le_map_of_not_isLocalExtr {f : I → ℝ} (hf : Continuous f)
    {a t b : I} (ht : t ∈ Ioo a b) (hn : ¬ IsLocalExtr f t) : 𝓝 (f t) ≤ Filter.map f (𝓝 t) := by
  intro S hs
  obtain ⟨u, v, htv, huv⟩ :=
    (mem_nhds_iff_exists_Ioo_subset' ⟨a, ht.1⟩ ⟨b, ht.2⟩).mp
      (show f ⁻¹' S ∈ 𝓝 t from hs)
  have hw := Ioo_mem_nhds htv.1 htv.2
  obtain ⟨p, hp, hl⟩ : ∃ p ∈ Ioo u v, f p < f t := by
    by_contra! h
    exact hn (Or.inl (Filter.mem_of_superset hw h))
  obtain ⟨q, hq, hr⟩ : ∃ q ∈ Ioo u v, f t < f q := by
    by_contra! h
    exact hn (Or.inr (Filter.mem_of_superset hw h))
  refine Filter.mem_of_superset (Icc_mem_nhds hl hr) ?_
  exact (isPreconnected_Ioo.intermediate_value hp hq hf.continuousOn).trans
    (image_subset_iff.mpr huv)

/-- At an interior extremum of a function composed with a real path, either
the path or the outer function has a local extremum. -/
theorem isLocalExtr_or_of_comp {f : I → ℝ} (hf : Continuous f) {g : ℝ → ℝ}
    {a t b : I} (ht : t ∈ Ioo a b) (h : IsLocalExtr (g ∘ f) t) :
    IsLocalExtr f t ∨ IsLocalExtr g (f t) := by
  refine or_iff_not_imp_left.mpr fun hn ↦ ?_
  have hle := nhds_le_map_of_not_isLocalExtr hf ht hn
  exact h.elim (fun hmin ↦ Or.inl (hle hmin)) (fun hmax ↦ Or.inr (hle hmax))

namespace SpokedCircle

/-- Possible heights of the first turn, bounded away from 0 and 1. -/
abbrev heights := Icc (1 / 4 : ℝ) (3 / 4)

/-- The path traversing the successive heights 0, r, r−1, 0 at equal
intervals of time. -/
def angle (r : heights) (t : I) : ℝ :=
  if (t : ℝ) ≤ 1 / 3 then 3 * t * r
  else if (t : ℝ) ≤ 2 / 3 then r.val + 1 - 3 * t
  else (3 * t - 3) * (1 - r.val)

/-- The path depends continuously on the height and parameter. -/
theorem continuous_angle : Continuous (fun p : heights × I ↦ angle p.1 p.2) := by
  unfold angle
  refine Continuous.if_le (by fun_prop) ?_ (continuous_subtypeVal.comp continuous_snd)
    continuous_const ?_
  · refine Continuous.if_le (by fun_prop) (by fun_prop) (continuous_subtypeVal.comp continuous_snd)
      continuous_const ?_
    intro p h
    rw [h]
    ring
  · intro p h
    rw [h, ite_eq_left (by norm_num : (1 / 3 : ℝ) ≤ 2 / 3)]
    ring

/-- The initial angle is zero. -/
theorem angle_zero (r : heights) : angle r 0 = 0 := by norm_num [angle]

/-- The final angle is zero. -/
theorem angle_one (r : heights) : angle r 1 = 0 := by norm_num [angle]

/-- The first turn has height r. -/
theorem angle_first (r : heights) :
    angle r ⟨1 / 3, by norm_num, by norm_num⟩ = r := by norm_num [angle]

/-- The second turn has height r−1. -/
theorem angle_second (r : heights) :
    angle r ⟨2 / 3, by norm_num, by norm_num⟩ = r.val - 1 := by norm_num [angle]; ring

/-- Along the whole path the height lies between the two turning values. -/
theorem angle_bounds (r : heights) (t : I) : angle r t ∈ Icc (r.val - 1) r.val := by
  have h₀ : 0 < r.val := lt_of_lt_of_le (by norm_num) r.property.1
  have h₁ : r.val < 1 := lt_of_le_of_lt r.property.2 (by norm_num)
  rw [mem_Icc, angle]
  split_ifs with h k
  · constructor <;> nlinarith [t.property.1]
  · constructor <;> linarith
  · constructor <;> nlinarith [t.property.2]

private theorem no_extremum {a b t : I} (ht : t ∈ Ioo a b) {f : I → ℝ}
    (he : IsLocalExtr f t) {S : Set I} (hs : S ∈ 𝓝 t)
    (h : StrictMonoOn f S ∨ StrictAntiOn f S) : False := by
  have hnear {U : Set I} (hu : U ∈ 𝓝 t) :
      ∃ l ∈ S ∩ U, ∃ r ∈ S ∩ U, l < t ∧ t < r := by
    obtain ⟨x, y, hxy, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset'
      ⟨a, ht.1⟩ ⟨b, ht.2⟩).mp (Filter.inter_mem hs hu)
    obtain ⟨l, hxl, hlt⟩ := exists_between hxy.1
    obtain ⟨r, htr, hry⟩ := exists_between hxy.2
    exact ⟨l, hsub ⟨hxl, hlt.trans hxy.2⟩, r, hsub ⟨hxy.1.trans htr, hry⟩, hlt, htr⟩
  have hst := mem_of_mem_nhds hs
  rcases he with he | he
  · obtain ⟨l, hl, r, hr, hlt, htr⟩ := hnear (show {s | f t ≤ f s} ∈ 𝓝 t from he)
    exact h.elim (fun hm ↦ (hm hl.1 hst hlt).not_ge hl.2)
      (fun hm ↦ (hm hst hr.1 htr).not_ge hr.2)
  · obtain ⟨l, hl, r, hr, hlt, htr⟩ := hnear (show {s | f s ≤ f t} ∈ 𝓝 t from he)
    exact h.elim (fun hm ↦ (hm hst hr.1 htr).not_ge hr.2)
      (fun hm ↦ (hm hl.1 hst hlt).not_ge hl.2)

/-- Every interior extremum has one of the two turning values. -/
theorem angle_extremum (r : heights) {a t b : I} (ht : t ∈ Ioo a b)
    (he : IsLocalExtr (angle r) t) : angle r t = r ∨ angle r t = r.val - 1 := by
  rcases lt_trichotomy (t : ℝ) (1 / 3) with h | h | h
  · exfalso
    refine no_extremum ht he ((isOpen_lt continuous_subtypeVal continuous_const).mem_nhds h)
      (Or.inl ?_)
    intro u hu v hv huv
    rw [angle, ite_eq_left (le_of_lt hu), angle, ite_eq_left (le_of_lt hv)]
    exact mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left (show (u : ℝ) < v from huv)
      (by norm_num)) (lt_of_lt_of_le (by norm_num) r.property.1)
  · exact Or.inl ((congrArg (angle r) (Subtype.ext h)).trans (angle_first r))
  rcases lt_trichotomy (t : ℝ) (2 / 3) with k | k | k
  · exfalso
    have hs : {s : I | (s : ℝ) ∈ Ioo (1 / 3) (2 / 3)} ∈ 𝓝 t :=
      (isOpen_Ioo.preimage continuous_subtypeVal).mem_nhds ⟨h, k⟩
    refine no_extremum ht he hs (Or.inr ?_)
    intro u hu v hv huv
    rw [angle, ite_eq_right hv.1.not_ge, ite_eq_left hv.2.le,
      angle, ite_eq_right hu.1.not_ge, ite_eq_left hu.2.le]
    linarith [show (u : ℝ) < v from huv]
  · exact Or.inr ((congrArg (angle r) (Subtype.ext k)).trans (angle_second r))
  · exfalso
    have hs : {s : I | 2 / 3 < (s : ℝ)} ∈ 𝓝 t :=
      (isOpen_lt continuous_const continuous_subtypeVal).mem_nhds k
    refine no_extremum ht he hs (Or.inl ?_)
    intro u hu v hv huv
    have h₀ : (1 / 3 : ℝ) < 2 / 3 := by norm_num
    rw [angle, ite_eq_right (h₀.trans hu).not_ge, ite_eq_right (not_le_of_gt hu),
      angle, ite_eq_right (h₀.trans hv).not_ge, ite_eq_right (not_le_of_gt hv)]
    exact mul_lt_mul_of_pos_right (by linarith [show (u : ℝ) < v from huv])
      (by linarith [r.property.2])

end SpokedCircle

end TopologyByExample
