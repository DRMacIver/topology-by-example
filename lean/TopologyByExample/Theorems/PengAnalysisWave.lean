/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Order.Floor
public import Mathlib.Analysis.Real.Pi.Bounds
public import TopologyByExample.Theorems.PengAnalysis
public import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
public import TopologyByExample.Spaces.MooreLSpace.Space

/-!
# Approximation by shifted waves in the Peng–Wu group

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The parameter at a given stage cannot have a nontrivial affine relation
over the earlier parameters, even modulo the integers. -/
theorem theta_avoid (β : Ω) {q : ℤ} (hq : q ≠ 0) {a : ℝ}
    (ha : a ∈ hull (theta '' Iio β)) : (((q : ℝ) * theta β + a : ℝ) : UnitAddCircle) ≠ 0 := by
  intro he
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff _).mp he
  rw [zsmul_one] at hn
  have h := theta_fresh β (q : ℚ) (by exact_mod_cast hq) a ha
  rw [Rat.smul_def, Rat.cast_intCast, ← hn] at h
  have hone : (1 : ℝ) ∈ hull (theta '' Iio β) := Submodule.subset_span (mem_insert _ _)
  have hmem : (n : ℝ) ∈ hull (theta '' Iio β) := by
    simpa [Rat.smul_def] using (hull (theta '' Iio β)).smul_mem (n : ℚ) hone
  exact h (Submodule.subset_span (mem_insert_of_mem _ ⟨_, hmem, rfl⟩))

/-- The parameters are independent in the additive circle. -/
theorem theta_independent : LinearIndependent ℤ (fun α ↦ (theta α : UnitAddCircle)) := by
  refine linearIndependent_iff'.mpr fun s g hsum i hi ↦ ?_
  by_contra h
  let t := s.filter fun j ↦ g j ≠ 0
  have ht : t.Nonempty := ⟨i, Finset.mem_filter.mpr ⟨hi, h⟩⟩
  let β := t.max' ht
  have hb : β ∈ t := Finset.max'_mem _ _
  let a := ∑ j ∈ t.erase β, (g j : ℝ) * theta j
  have ha : a ∈ hull (theta '' Iio β) := by
    refine Submodule.sum_mem _ fun j hj ↦ ?_
    obtain ⟨hne, hj'⟩ := Finset.mem_erase.mp hj
    have hm : theta j ∈ hull (theta '' Iio β) := Submodule.subset_span
      (mem_insert_of_mem _ ⟨j, lt_of_le_of_ne (Finset.le_max' _ _ hj') hne, rfl⟩)
    simpa [Rat.smul_def] using (hull (theta '' Iio β)).smul_mem (g j : ℚ) hm
  apply theta_avoid β (Finset.mem_filter.mp hb).2 ha
  have hh : (g β : ℝ) * theta β + a = ∑ j ∈ t, (g j : ℝ) * theta j := by
    rw [add_comm]
    exact Finset.sum_erase_add _ _ hb
  rw [hh, QuotientAddGroup.mk_sum, ← hsum]
  refine (Finset.sum_congr rfl (g := fun j ↦ g j • (theta j : UnitAddCircle)) ?_).trans ?_
  · intro j _
    rw [← zsmul_eq_mul, AddCircle.coe_zsmul]
  · refine Finset.sum_subset (Finset.filter_subset _ _) ?_
    intro j hj hn
    simp only [t, Finset.mem_filter, hj, true_and, ne_eq, not_not] at hn
    rw [hn, zero_smul]

open Real in
/-- Arbitrarily short right neighbourhoods of zero see every value of the wave. -/
theorem wave_hits (y : ℝ) {r : ℝ} (hr : 0 < r) : ∃ x ∈ Ioo 0 r, wave x = y := by
  obtain ⟨n, hn⟩ := exists_nat_gt (max r⁻¹ |y|)
  let a := π / 2 + n * (2 * π)
  have ha : max r⁻¹ |y| < a := by
    unfold a
    have hp : 1 < 2 * π := by linarith [pi_gt_three]
    have := mul_le_mul_of_nonneg_left hp.le (Nat.cast_nonneg (α := ℝ) n)
    exact hn.trans_le (by linarith [pi_pos])
  have hs : sin a = 1 := by unfold a; rw [sin_add_nat_mul_two_pi, sin_pi_div_two]
  have hy : y ∈ Icc ((a + π) * sin (a + π)) (a * sin a) := by
    rw [sin_add_pi, hs]
    have := abs_lt.mp (lt_of_le_of_lt (le_max_right _ _) ha)
    constructor <;> linarith [pi_pos]
  obtain ⟨t, ht, h⟩ := intermediate_value_Icc' (a := a) (b := a + π)
    (by linarith [pi_pos]) (f := fun x ↦ x * sin x)
    (continuous_id.mul continuous_sin).continuousOn hy
  have ht' : r⁻¹ < t := ((le_max_left _ _).trans_lt ha).trans_le ht.1
  have hp := (inv_pos.mpr hr).trans ht'
  exact ⟨t⁻¹, ⟨inv_pos.mpr hp, (inv_lt_comm₀ hp hr).mpr ht'⟩, by simpa [wave] using h⟩

/-- The periodic extension of the wave from the fundamental interval. -/
def pulse (x : ℝ) := wave (Int.fract x)

/-- Equal phases give the same value after shifting. -/
theorem pulse_shift {x y : ℝ} (h : (x : UnitAddCircle) = y) (s : ℝ) :
    pulse (x + s) = pulse (y + s) := by
  have hd : ((↑(x - y) : UnitAddCircle)) = 0 := by rw [AddCircle.coe_sub, h, sub_self]
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff _).mp hd
  rw [zsmul_one] at hn
  unfold pulse
  rw [show x + s = y + s + n by linarith, Int.fract_add_intCast]

private theorem continuousAt_pulse {x : ℝ} (h : Int.fract x ≠ 0) : ContinuousAt pulse x := by
  have hf := continuousAt_fract (show x ≠ ↑⌊x⌋ from
    fun he ↦ h (Int.fract_eq_zero_iff.mpr ⟨_, he.symm⟩))
  have hi := hf.inv₀ h
  exact hi.mul (Real.continuous_sin.continuousAt.comp hi)

variable {l : ℕ}

/-- At a phase where precisely the first argument is integral, the first
wave can be given an arbitrary value while all the other terms change
as little as desired. -/
theorem approximate (n : Fin (l + 1) → ℤ) (hn : n 0 ≠ 0) (s : Fin (l + 1) → ℝ)
    (hs : ∀ j : Fin l, Int.fract (-s 0 + s j.succ) ≠ 0)
    {U : Set ℝ} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ x : ℝ, (∑ j, (n j : ℝ) * pulse (x + s j)) ∈ U ∧
      ∀ j, Int.fract (x + s j) ≠ 0 := by
  obtain ⟨y, hy⟩ := hu
  let g := fun t : ℝ ↦ ∑ j : Fin l, (n j.succ : ℝ) * pulse (t - s 0 + s j.succ)
  have hg : ContinuousAt g 0 := by
    refine tendsto_finsetSum _ fun j _ ↦ tendsto_const_nhds.mul ?_
    have hh : ContinuousAt (fun t ↦ t - s 0 + s j.succ) (0 : ℝ) := by fun_prop
    exact (continuousAt_pulse (by simpa using hs j)).comp hh
  have hev : ∀ᶠ t in 𝓝 (0 : ℝ), ∀ j : Fin l, Int.fract (t - s 0 + s j.succ) ≠ 0 := by
    refine eventually_all.mpr fun j ↦ ?_
    have hh : ContinuousAt (fun t ↦ t - s 0 + s j.succ) (0 : ℝ) := by fun_prop
    have h' : Int.fract (0 - s 0 + s j.succ) ≠ 0 := by simpa using hs j
    have hf := continuousAt_fract (show (0 : ℝ) - s 0 + s j.succ ≠ ↑⌊0 - s 0 + s j.succ⌋
      from fun he ↦ h' (Int.fract_eq_zero_iff.mpr ⟨_, he.symm⟩))
    exact (hf.tendsto.comp hh.tendsto).eventually (isOpen_ne.mem_nhds h')
  have hv : ∀ᶠ t in 𝓝 (0 : ℝ), y - g 0 + g t ∈ U :=
    (tendsto_const_nhds.add hg).eventually (ho.mem_nhds (by simpa using hy))
  obtain ⟨r, hr, hr'⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp
    (mem_nhdsWithin_of_mem_nhds (hev.and hv))
  obtain ⟨t, ht, ht'⟩ := wave_hits ((y - g 0) / n 0) (lt_min (show 0 < r from hr) one_pos)
  obtain ⟨h₁, h₂⟩ := hr' ⟨ht.1, ht.2.trans_le (min_le_left _ _)⟩
  have hf : Int.fract (t - s 0 + s 0) = t := by
    rw [sub_add_cancel, Int.fract_eq_self.mpr ⟨ht.1.le, ht.2.trans_le (min_le_right _ _)⟩]
  refine ⟨t - s 0, ?_, Fin.cases (by rw [hf]; exact ht.1.ne') h₁⟩
  rw [Fin.sum_univ_succ, pulse, hf, ht', mul_div_cancel₀ _ (by exact_mod_cast hn)]
  exact h₂

private theorem offset_distinct {α : Ω} {b : Fin (l + 1) → Ω} (hb : StrictMono b)
    (ha : α < b 0) (d : Fin (l + 1) → ℤ) (j : Fin l) :
    Int.fract (-(theta α * d 0 + theta (b 0)) +
      (theta α * d j.succ + theta (b j.succ))) ≠ 0 := by
  have hlt := hb j.succ_pos
  let M := hull (theta '' Iio (b j.succ))
  have hm : theta α ∈ M := Submodule.subset_span (mem_insert_of_mem _ ⟨α, ha.trans hlt, rfl⟩)
  have hk : theta (b 0) ∈ M := Submodule.subset_span (mem_insert_of_mem _ ⟨_, hlt, rfl⟩)
  have hd (i) : theta α * d i ∈ M := by
    simpa [Rat.smul_def, mul_comm] using M.smul_mem (d i : ℚ) hm
  intro he
  obtain ⟨n, hn⟩ := Int.fract_eq_zero_iff.mp he
  apply theta_avoid _ (q := 1) one_ne_zero (M.sub_mem (hd j.succ) (M.add_mem (hd 0) hk))
  refine (AddCircle.coe_eq_zero_iff _).mpr ⟨n, ?_⟩
  rw [zsmul_one, hn]
  push_cast
  ring


/-- A target interval can be attained for an open set of phases and for
all nearby choices of the parameters, simultaneously. -/
theorem phase_neighbourhood {α : Ω} {b : Fin (l + 1) → Ω} (hb : StrictMono b)
    (ha : α < b 0) (d n : Fin (l + 1) → ℤ) (hn : n 0 ≠ 0)
    {U : Set ℝ} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ O : Set UnitAddCircle, IsOpen O ∧ O.Nonempty ∧
      ∃ V ∈ 𝓝 (theta α), ∃ W ∈ 𝓝 (theta ∘ b), ∀ x : ℝ, (x : UnitAddCircle) ∈ O →
        ∀ y ∈ V, ∀ z ∈ W, (∑ j, (n j : ℝ) * pulse (x + (y * d j + z j))) ∈ U := by
  let s := fun j ↦ theta α * d j + theta (b j)
  obtain ⟨x, hx, hx'⟩ := approximate n hn s (offset_distinct hb ha d) ho hu
  let F := fun p : ℝ × ℝ × (Fin (l + 1) → ℝ) ↦
    ∑ j, (n j : ℝ) * pulse (p.1 + (p.2.1 * d j + p.2.2 j))
  have hc : ContinuousAt F (x, theta α, theta ∘ b) := by
    refine tendsto_finsetSum _ fun j _ ↦ tendsto_const_nhds.mul ?_
    have hh : Continuous (fun p : ℝ × ℝ × (Fin (l + 1) → ℝ) ↦
        p.1 + (p.2.1 * d j + p.2.2 j)) := by fun_prop
    exact (continuousAt_pulse (hx' j)).tendsto.comp (hh.tendsto _)
  obtain ⟨P, hp, Q, hq, ht⟩ := mem_nhds_prod_iff.mp (hc.preimage_mem_nhds (ho.mem_nhds hx))
  obtain ⟨V, hv, W, hw, hs⟩ := mem_nhds_prod_iff.mp hq
  obtain ⟨P', hP, hP', hxP⟩ := mem_nhds_iff.mp hp
  refine ⟨(fun x : ℝ ↦ (x : UnitAddCircle)) '' P', QuotientAddGroup.isOpenMap_coe P' hP',
    ⟨_, mem_image_of_mem _ hxP⟩, V, hv, W, hw, ?_⟩
  rintro t ⟨r, hr, he⟩ y hy z hz
  simp_rw [pulse_shift (x := t) (y := r) he.symm]
  exact ht (show (r, y, z) ∈ P ×ˢ Q from ⟨hP hr, hs ⟨hy, hz⟩⟩)

end TopologyByExample.PengWu
