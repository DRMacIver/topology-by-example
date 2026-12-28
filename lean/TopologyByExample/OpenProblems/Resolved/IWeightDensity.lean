/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Theorems.CpInterpolation
import TopologyByExample.OpenProblems.Resolved.RetractionLayers

/-!
# The density of a function space and the `i`-weight

If a Tychonoff space `X` condenses onto a Tychonoff space of weight at most an infinite cardinal
`κ`, then `C_p(X)` has a dense subset of size at most `κ` which consists of bounded functions. This
is one half of the equality of the density of `C_p(X)` and the `i`-weight of `X`, which is due to
N. Noble and A. V. Arhangel'skii.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Cardinal

public section

namespace TopologyByExample.OpenProblems.Resolved.SpreadDSeparable

variable {X : Type} [TopologicalSpace X]

/-- The `i`-weight is attained by a condensation and a base. -/
private theorem exists_condensation [T35Space X] : ∃ (Y : Type) (_ : TopologicalSpace Y)
    (f : X → Y) (B : Set (Set Y)), T35Space Y ∧ Continuous f ∧ Bijective f ∧
      IsTopologicalBasis B ∧ #B ≤ QagtPartQ2.topIWeight X := by
  have h1 : (QagtPartQ2.topIWeight X) ∈ {κ : Cardinal.{0} | ∃ (Y : Type) (_ : TopologicalSpace Y)
      (f : X → Y), T35Space Y ∧ Continuous f ∧ Bijective f ∧ topWeight Y ≤ κ} :=
    csInf_mem ⟨topWeight X, X, inferInstance, id, inferInstance, continuous_id, bijective_id,
      le_rfl⟩
  obtain ⟨Y, _, f, hY, hf, hfb, hw⟩ := h1
  have h2 : topWeight Y ∈ {κ : Cardinal.{0} | ∃ B : Set (Set Y), IsTopologicalBasis B ∧ #B = κ} :=
    csInf_mem ⟨_, _, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hB, hBw⟩ := h2
  exact ⟨Y, _, f, B, hY, hf, hfb, hB, hBw.trans_le hw⟩

/-- **Small dense sets of bounded functions.** -/
theorem exists_dense_family [T35Space X] {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    (h : QagtPartQ2.topIWeight X ≤ κ) : ∃ (ι : Type) (g : ι → CpSpace X), Nonempty ι ∧ #ι ≤ κ ∧
      DenseRange g ∧ ∀ e, ∃ n : ℕ, ∀ x, |(g e).val x| ≤ n := by
  classical
  obtain ⟨Y, _, f, B, _, hf, hfb, hB, hBκ⟩ := exists_condensation (X := X)
  let Good (e : Finset (B × ℚ × ℚ)) (g : Y → ℝ) : Prop :=
    Continuous g ∧ ∀ c ∈ e, ∀ y ∈ c.1.val, (c.2.1 : ℝ) < g y ∧ g y < c.2.2
  let G (e : Finset (B × ℚ × ℚ)) : {g : Y → ℝ // Continuous g} :=
    if h : ∃ g, Good e g then ⟨h.choose, h.choose_spec.1⟩ else ⟨fun _ ↦ 0, continuous_const⟩
  have hG {e} (h : ∃ g, Good e g) : Good e (G e).val := by
    simp only [G, h, ↓reduceDIte]
    exact h.choose_spec
  let g (e : Finset (B × ℚ × ℚ) × ℕ) : CpSpace X :=
    ⟨fun x ↦ max (-(e.2 : ℝ)) (min e.2 ((G e.1).val (f x))),
      continuous_const.max (continuous_const.min ((G e.1).property.comp hf))⟩
  have hcard : #(Finset (B × ℚ × ℚ) × ℕ) ≤ κ := by
    have h1 : #(B × ℚ × ℚ) ≤ κ := by
      rw [mk_prod, lift_id, lift_id]
      exact mul_le_of_le hκ (hBκ.trans h) ((mk_le_aleph0 (α := ℚ × ℚ)).trans hκ)
    have h2 : #(Finset (B × ℚ × ℚ)) ≤ κ := by
      rcases finite_or_infinite (B × ℚ × ℚ) with h | h
      · exact mk_le_aleph0.trans hκ
      · exact (mk_finset_of_infinite _).trans_le h1
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le hκ h2 (mk_le_aleph0.trans hκ)
  refine ⟨_, g, inferInstance, hcard, ?_, fun e ↦ ⟨e.2, fun x ↦ abs_le.mpr ⟨le_max_left _ _,
    max_le (neg_le_self e.2.cast_nonneg) (min_le_left _ _)⟩⟩⟩
  refine dense_iff_inter_open.mpr ?_
  rintro O hO ⟨φ, hφ⟩
  obtain ⟨F, ε, hε, hF⟩ := RetractionSystem.exists_basic φ hO hφ
  let f' := Equiv.ofBijective f hfb
  obtain ⟨u, hu⟩ := PointwiseFunctionSpace.exists_interpolant (F.image f).finite_toSet
    (φ.val ∘ f'.symm)
  have huφ (x) (hx : x ∈ F) : u.toFun (f x) = φ.val x := by
    rw [hu _ (Finset.mem_coe.mpr (Finset.mem_image_of_mem f hx))]
    exact congrArg φ.val (f'.symm_apply_apply x)
  have key (x : F) : ∃ c : B × ℚ × ℚ, f x ∈ c.1.val ∧
      (∀ y ∈ c.1.val, (c.2.1 : ℝ) < u.toFun y ∧ u.toFun y < c.2.2) ∧
        φ.val x - ε < c.2.1 ∧ c.2.2 < φ.val x + ε := by
    obtain ⟨a, ha, ha'⟩ := exists_rat_btwn (show φ.val x - ε < φ.val x by linarith)
    obtain ⟨b, hb, hb'⟩ := exists_rat_btwn (show φ.val x < φ.val x + ε by linarith)
    obtain ⟨V, hV, hxV, hVu⟩ := hB.exists_subset_of_mem_open
      (show f x ∈ u.toFun ⁻¹' Ioo a b by
        rw [mem_preimage, huφ x x.property]
        exact ⟨ha', hb⟩)
      (isOpen_Ioo.preimage u.toContinuousMap.continuous)
    exact ⟨(⟨V, hV⟩, a, b), hxV, fun y hy ↦ hVu hy, ha, hb'⟩
  choose c hcx hcu hca hcb using key
  have hgood := hG (e := Finset.univ.image c) ⟨u.toFun, u.toContinuousMap.continuous, fun d hd ↦ by
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hd
    exact hcu x⟩
  have hclose (x) (hx : x ∈ F) : |(G (Finset.univ.image c)).val (f x) - φ.val x| < ε := by
    have h1 := hgood.2 (c ⟨x, hx⟩) (Finset.mem_image_of_mem c (Finset.mem_univ _)) _ (hcx ⟨x, hx⟩)
    exact abs_lt.mpr ⟨by linarith [h1.1, hca ⟨x, hx⟩], by linarith [h1.2, hcb ⟨x, hx⟩]⟩
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ∀ x ∈ F, |(G (Finset.univ.image c)).val (f x)| ≤ n := by
    obtain ⟨n, hn⟩ := exists_nat_ge (∑ x ∈ F, |(G (Finset.univ.image c)).val (f x)|)
    exact ⟨n, fun x hx ↦ (Finset.single_le_sum (f := fun x ↦ |(G (Finset.univ.image c)).val (f x)|)
      (fun x _ ↦ abs_nonneg _) hx).trans hn⟩
  refine ⟨g (Finset.univ.image c, n), hF _ fun x hx ↦ ?_, mem_range_self _⟩
  have h1 : (g (Finset.univ.image c, n)).val x = (G (Finset.univ.image c)).val (f x) := by
    change max (-(n : ℝ)) (min n ((G (Finset.univ.image c)).val (f x))) = _
    rw [min_eq_right (abs_le.mp (hn x hx)).2, max_eq_right (abs_le.mp (hn x hx)).1]
  rw [h1]
  exact hclose x hx

end TopologyByExample.OpenProblems.Resolved.SpreadDSeparable
