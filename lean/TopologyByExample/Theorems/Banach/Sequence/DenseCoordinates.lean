/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.DenseReal
public import TopologyByExample.Theorems.Banach.Sequence.Perturbation
public import TopologyByExample.Theorems.Banach.Sequence.Mazur
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Countable dense coordinate restrictions in ℓᵖ

A countable family of changes between countable dense real sets can be
implemented by one arbitrarily small ambient homeomorphism. Applying the
Mazur map first allows the norm exponent to change as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open scoped ENNReal lp

namespace TopologyByExample.Banach

variable {ι : Type*} [Countable ι] {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)]

/-- A strictly positive ℓᵖ family of arbitrarily small norm on a countable set. -/
theorem exists_small_positive_lp {ε : ℝ} (hε : 0 < ε) :
    ∃ x : ℓ^p(ι, ℝ), ‖x‖ < ε ∧ ∀ i, 0 < x i := by
  obtain ⟨n, hn⟩ := Countable.exists_injective_nat ι
  let a : ι → ℝ := fun i ↦ (1 / 2 : ℝ) ^ n i
  have ha (i : ι) : 0 < a i := by unfold a; positivity
  have hm : Memℓp a 1 := by
    apply memℓp_gen
    simp only [ENNReal.toReal_one, Real.rpow_one, Real.norm_of_nonneg (ha _).le]
    exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).comp_injective hn
  let v : ℓ^p(ι, ℝ) := ⟨a, hm.of_exponent_ge Fact.out⟩
  have h : 0 < ‖v‖ + 1 := by positivity
  refine ⟨(ε / (‖v‖ + 1)) • v, ?_, fun i ↦ ?_⟩
  · rw [norm_smul, Real.norm_of_nonneg (div_pos hε h).le, div_mul_eq_mul_div, div_lt_iff₀ h,
      mul_add, mul_one]
    exact lt_add_of_pos_right _ hε
  exact mul_pos (div_pos hε h) (ha _)

variable {D E : ι → Set ℝ}

/-- Change all the dense sets by an arbitrarily small ambient homeomorphism
of a fixed ℓᵖ space. -/
theorem exists_small_lpCoordinates (hp : p ≠ ∞)
    (hc : ∀ i, (D i).Countable) (hd : ∀ i, Dense (D i))
    (hc' : ∀ i, (E i).Countable) (hd' : ∀ i, Dense (E i)) {ε : ℝ} (hε : 0 < ε) :
    ∃ f : ℓ^p(ι, ℝ) ≃ₜ ℓ^p(ι, ℝ), (∀ x, dist (f x) x < ε) ∧
      ∀ x i, x i ∈ D i ↔ f x i ∈ E i := by
  obtain ⟨δ, hδε, hδ⟩ := exists_small_positive_lp (ι := ι) (p := p) hε
  choose e he h using fun i ↦ exists_small_homeomorph (hc i) (hd i) (hc' i) (hd' i) (hδ i)
  let f := lpPerturbation (E := fun _ ↦ ℝ) e (lp.memℓp δ) he hp
  have hf (x : ℓ^p(ι, ℝ)) (i : ι) : f x i = e i (x i) := lpPerturbation_apply _ _ _ _ _ _
  refine ⟨f, fun x ↦ ?_, fun x i ↦ by rw [hf]; exact h _ _⟩
  rw [dist_eq_norm]
  refine lt_of_le_of_lt (lp.norm_mono (zero_lt_one.trans_le (Fact.out : 1 ≤ p)).ne'
    (fun i ↦ ?_)) hδε
  change ‖f x i - x i‖ ≤ ‖δ i‖
  rw [hf, ← dist_eq_norm, Real.norm_of_nonneg (hδ _).le]
  exact he _ _

/-- Any two countable dense coordinate specifications over a countable index
are equivalent by an ambient homeomorphism, even with a change of exponent. -/
theorem exists_lpCoordinates (hp : p ≠ ∞) (hq : q ≠ ∞)
    (hc : ∀ i, (D i).Countable) (hd : ∀ i, Dense (D i))
    (hc' : ∀ i, (E i).Countable) (hd' : ∀ i, Dense (E i)) :
    ∃ f : ℓ^p(ι, ℝ) ≃ₜ ℓ^q(ι, ℝ), ∀ x i, x i ∈ D i ↔ f x i ∈ E i := by
  let u : ℝ ≃ₜ ℝ := radialPowerHomeomorph
    (div_pos (toReal_pos_of_ne_top hp) (toReal_pos_of_ne_top hq))
  obtain ⟨f, _, hf⟩ := exists_small_lpCoordinates hq (D := fun i ↦ u '' D i)
    (fun i ↦ (hc i).image u)
    (fun i ↦ u.surjective.denseRange.dense_image u.continuous (hd i)) hc' hd' zero_lt_one
  refine ⟨(mazur hp hq).trans f, fun x i ↦ ?_⟩
  rw [Homeomorph.trans_apply, ← hf]
  exact (u.injective.mem_set_image).symm

/-- Homeomorphism of the restricted spaces with their inherited norm topologies. -/
def lpDenseCoordinates (hp : p ≠ ∞) (hq : q ≠ ∞)
    (hc : ∀ i, (D i).Countable) (hd : ∀ i, Dense (D i))
    (hc' : ∀ i, (E i).Countable) (hd' : ∀ i, Dense (E i)) :
    {x : ℓ^p(ι, ℝ) // ∀ i, x i ∈ D i} ≃ₜ {x : ℓ^q(ι, ℝ) // ∀ i, x i ∈ E i} :=
  let h := exists_lpCoordinates hp hq hc hd hc' hd'
  h.choose.subtype fun x ↦ forall_congr' (h.choose_spec x)

end TopologyByExample.Banach
