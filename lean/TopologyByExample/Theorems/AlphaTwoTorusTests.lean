/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoTorusMatrix

/-!
# Integer tests on the circle product

An integer vector induces a continuous character on the compact
product. A pointwise null sequence of these characters is eventually
zero, by Baire and a finite cover by translates. The columns detect
the whole sequence, since it involves only countably many rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Finsupp

namespace TopologyByExample.Alpha.Torus

/-- Finitely supported integer coefficients for combinations of rows. -/
abbrev Vector := I →₀ ℤ

private def value (w : Vector) (x : K) : T := linearCombination ℤ x w

private theorem value_sub (w : Vector) (x y : K) :
    value w (x - y) = value w x - value w y := by
  simp [value, linearCombination_apply, Finsupp.sum, smul_sub, Finset.sum_sub_distrib]

private theorem detect (w : Vector) (h : ∀ x, ‖value w x‖ ≤ 1 / 4) : w = 0 := by
  classical
  ext i
  by_contra hn
  have hi : (w i : ℝ) ≠ 0 := by exact_mod_cast hn
  let r := ((1 : ℝ) / 2) / (w i : ℝ)
  have he : value w (Pi.single i (r : T)) = (((1 : ℝ) / 2 : ℝ) : T) := by
    rw [value, linearCombination_single_index, ← AddCircle.coe_zsmul, zsmul_eq_mul]
    exact congrArg (fun a : ℝ ↦ (a : T)) (mul_div_cancel₀ _ hi)
  have hb := h (Pi.single i (r : T))
  rw [he, AddCircle.norm_half_period_eq] at hb
  norm_num at hb

private theorem null (w : ℕ → Vector) (h : ∀ x, Tendsto (fun n ↦ value (w n) x) atTop (𝓝 0)) :
    ∀ᶠ n in atTop, w n = 0 := by
  let E (k : ℕ) := ⋂ n ∈ Ici k, {x | ‖value (w n) x‖ ≤ 1 / 8}
  have hc (k) : IsClosed (E k) := by
    refine isClosed_biInter fun n _ ↦ isClosed_le (Continuous.norm ?_) continuous_const
    change Continuous (fun x : K ↦ linearCombination ℤ x (w n))
    simp only [linearCombination_apply, Finsupp.sum]
    exact continuous_finsetSum _ fun i _ ↦ (continuous_zsmul (w n i)).comp (continuous_apply i)
  have he (x) : ∀ᶠ n in atTop, ‖value (w n) x‖ ≤ 1 / 8 :=
    ((h x).norm.eventually (ge_mem_nhds (by norm_num)))
  have hcov : ⋃ k, E k = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨k, hk⟩ := eventually_atTop.mp (he x)
    exact mem_iUnion.mpr ⟨k, mem_iInter₂.mpr hk⟩
  obtain ⟨k, x, hx⟩ := nonempty_interior_of_iUnion_of_closed hc hcov
  let U (t : K) := (fun y ↦ y - t) ⁻¹' interior (E k)
  have ho (t) : IsOpen (U t) := isOpen_interior.preimage (continuous_id.sub continuous_const)
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover U ho (by
    intro y _
    refine mem_iUnion.mpr ⟨y - x, ?_⟩
    change y - (y - x) ∈ interior (E k)
    rwa [sub_sub_cancel])
  filter_upwards [eventually_ge_atTop k, (eventually_all_finset F).mpr
    fun t _ ↦ he t] with n hn hh
  apply detect
  intro y
  obtain ⟨t, ht, hyt⟩ := mem_iUnion₂.mp (hf (mem_univ y))
  have hyt' : y - t ∈ E k := interior_subset hyt
  have hy : ‖value (w n) (y - t)‖ ≤ 1 / 8 := mem_iInter₂.mp hyt' n hn
  rw [value_sub] at hy
  have hh' := norm_add_le (value (w n) y - value (w n) t) (value (w n) t)
  rw [sub_add_cancel] at hh'
  linarith [hh t ht]

/-- The paired sum belonging to a finite vector of integer coefficients. -/
def Matrix.combine (a : Matrix) := linearCombination ℤ a.row

private theorem Matrix.column (a : Matrix) (w : Vector) (j : I) :
    (a.combine w).2 j = value w (a.row j).2 := by
  simp only [combine, value, linearCombination_apply, Finsupp.sum, Prod.snd_sum, Finset.sum_apply,
    Prod.smul_snd, Pi.smul_apply]
  exact Finset.sum_congr rfl fun i _ ↦ congrArg (w i • ·) (a.symm i j)

/-- If the second components of the combinations tend to zero, then
all coefficients are eventually zero. -/
theorem Matrix.eventually_zero (a : Matrix) (w : ℕ → Vector)
    (h : Tendsto (fun n ↦ (a.combine (w n)).2) atTop (𝓝 0)) :
    ∀ᶠ n in atTop, w n = 0 := by
  apply null
  intro x
  let J := ⋃ n, ((w n).support : Set I)
  obtain ⟨_, ⟨j, rfl⟩, -, hj⟩ := a.full J
    (countable_iUnion fun _ ↦ Finset.countable_toSet _) (0, x)
  refine (tendsto_pi_nhds.mp h j).congr fun n ↦ ?_
  rw [a.column]
  simp only [value, linearCombination_apply, Finsupp.sum]
  exact Finset.sum_congr rfl fun i hi ↦ congrArg (w n i • ·) (hj (mem_iUnion.mpr ⟨n, hi⟩))

/-- A zero second component forces the coefficient vector to be zero. -/
theorem Matrix.zero (a : Matrix) {w : Vector} (h : (a.combine w).2 = 0) : w = 0 :=
  (a.eventually_zero (fun _ ↦ w) (h.symm ▸ tendsto_const_nhds)).exists.choose_spec

end TopologyByExample.Alpha.Torus
