/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileSumGauges
public import Mathlib.Analysis.PSeries
import Mathlib.Tactic

/-!
# Character convergence on summability subgroups

Pointwise convergence on a summability subgroup gives uniform control
of all characters on a neighborhood in the Polish topology. We use
the chord distance on the circle for quantitative estimates.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SummableTests


@[expose] public noncomputable section

/-- Chord length from the identity in the circle. -/
def len (z : Circle) := ‖(z : ℂ) - 1‖

theorem len_pos (z) : 0 ≤ len z := norm_nonneg _

theorem len_one : len 1 = 0 := by simp [len]

theorem len_dist (z w : Circle) : len (z / w) = dist z w := by
  change ‖((z / w : Circle) : ℂ) - 1‖ = dist (z : ℂ) (w : ℂ)
  rw [dist_eq_norm, ← mul_one ‖((z / w : Circle) : ℂ) - 1‖, ← Circle.norm_coe w,
    ← norm_mul, sub_mul, one_mul, ← Circle.coe_mul, div_mul_cancel]

theorem len_inv (z : Circle) : len z⁻¹ = len z := by
  simpa [one_div] using (len_dist 1 z).trans ((dist_comm _ _).trans (len_dist z 1).symm)

theorem len_mul (z w) : len (z*w) ≤ len z + len w := by
  have h := dist_triangle (z*w) w (1:Circle)
  simpa only [← len_dist, div_one, mul_div_cancel_right] using h

theorem len_sub (z w) : len (z/w) ≤ len z + len w := by
  simpa [div_eq_mul_inv,len_inv] using len_mul z w⁻¹

theorem continuous_len : Continuous len :=
  (continuous_subtypeVal.sub continuous_const).norm

theorem len_to_one {f : ℕ → Circle} :
    Tendsto f atTop (𝓝 1) ↔ Tendsto (fun i => len (f i)) atTop (𝓝 0) := by
  rw [tendsto_iff_dist_tendsto_zero]
  simp [←len_dist]

/-- The harmonic scale for successive peaks. -/
def r (j : ℕ) : ℝ := 1 / ((j:ℝ)+1)

/-- The drop between two consecutive scales. -/
def err (j : ℕ) := r j - r (j+1)

theorem r_pos (j) : 0 < r j := by unfold r; positivity

theorem err_pos (j) : 0 < err j := by
  simp only [err,r,sub_pos]
  exact one_div_lt_one_div_of_lt (by positivity) (by simp)

theorem r_lim : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat

theorem r_not_summable : ¬ Summable r := by
  intro h
  apply Real.not_summable_one_div_natCast
  apply (summable_nat_add_iff 1).mp
  unfold r at h
  simpa using h

variable {X : Type} [CommGroup X] [TopologicalSpace X]

/-- Weight the chord lengths of a sequence of characters. -/
def fromChars (χ : ℕ → ContinuousMonoidHom X Circle) (w : ℕ → ℝ)
    (hw : ∀ i, 0 ≤ w i) : Gauge X where
  q i x := w i * len (χ i x)
  pos i x := mul_nonneg (hw _) (len_pos _)
  one i := by rw [map_one,len_one,mul_zero]
  inv i x := by rw [map_inv,len_inv]
  mul i x y := by
    rw [map_mul, ← mul_add]
    exact mul_le_mul_of_nonneg_left (len_mul _ _) (hw i)
  cont i := continuous_const.mul (continuous_len.comp (χ i).continuous)

theorem char_control [IsTopologicalGroup X] [BaireSpace X]
    (v : ℕ → (X →* Circle)) (hc : ∀ i, Continuous (v i))
    (hv : ∀ x, Tendsto (fun i => v i x) atTop (𝓝 1)) {δ : ℝ} (hδ : 0 < δ) :
    ∃ U ∈ 𝓝 (1:X), ∀ x ∈ U, ∀ n, len (v n x) ≤ δ := by
  let F (m : ℕ) := ⋂ n ≥ m, {x | len (v n x) ≤ δ / 2}
  have hf (m) : IsClosed (F m) := isClosed_iInter fun n => isClosed_iInter fun _ =>
    isClosed_le (continuous_len.comp (hc n)) continuous_const
  have hcov : (⋃ m, F m) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨m,hm⟩ := eventually_atTop.mp
      ((len_to_one.mp (hv x)).eventually_le_const (half_pos hδ))
    exact mem_iUnion.mpr ⟨m,mem_iInter₂.mpr hm⟩
  obtain ⟨m,x,hx⟩ := nonempty_interior_of_iUnion_of_closed hf hcov
  have htail : ∀ᶠ y in 𝓝 (1:X), ∀ n ≥ m, len (v n y) ≤ δ := by
    have ht : ∀ᶠ y in 𝓝 (1:X), y*x ∈ F m :=
      ((continuous_id.mul continuous_const).tendsto _)
        (by simpa using mem_interior_iff_mem_nhds.mp hx)
    filter_upwards [ht] with y hy n hn
    have h := len_sub (v n (y*x)) (v n x)
    rw [map_mul,mul_div_cancel_right] at h
    have h₁ : len (v n (y*x)) ≤ δ/2 := mem_iInter₂.mp hy n hn
    rw [map_mul] at h₁
    have h₂ : len (v n x) ≤ δ/2 := mem_iInter₂.mp (interior_subset hx) n hn
    linarith
  have hhead : ∀ᶠ y in 𝓝 (1:X), ∀ n ∈ Finset.range m, len (v n y) ≤ δ :=
    (eventually_all_finset _).mpr fun n _ =>
      ((continuous_len.comp (hc n)).tendsto _).eventually_le_const
        (by simpa [Function.comp_def,len_one] using hδ)
  refine ⟨_, inter_mem htail hhead, fun y h n => ?_⟩
  rcases le_or_gt m n with hn | hn
  · exact h.1 n hn
  exact h.2 n (Finset.mem_range.mpr hn)

end

end TopologyByExample.OpenProblems.Resolved.SummableTests
