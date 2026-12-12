/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Regular
public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Escape
import Mathlib.Topology.Semicontinuity.Basic

/-!
# Test vectors for the escape estimates

Given a subadditive symmetric length `d`, possibly discontinuous, enlarge the cone
`(1 - d)₊` on an open set by taking a supremum of right translates. This gives a
measurable test function. As in the escape arguments in Tao, *Hilbert's Fifth Problem
and Related Topics*, section 1.5, its left translations are Lipschitz for `d`.
We use the resulting vectors in Haar `L²` for both weighted trapping and the
commutator estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open MeasureTheory
open scoped Pointwise ComplexInnerProductSpace

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- A symmetric length with small unit ball. -/
structure CutLength (U : Set G) (d : G → ℝ) : Prop where
  /-- Nonnegativity. -/
  nonneg : ∀ x, 0 ≤ d x
  /-- Value at the identity. -/
  one : d 1 = 0
  /-- Symmetry. -/
  inv : ∀ x, d x⁻¹ = d x
  /-- Subadditivity. -/
  mul : ∀ x y, d (x * y) ≤ d x + d y
  /-- The open unit ball stays in the prescribed set. -/
  small : ∀ x, d x < 1 → x ∈ U

private theorem exists_bump {U : Set G} (hn : U ∈ 𝓝 (1 : G)) (d : G → ℝ)
    (hd : CutLength U d) :
    ∃ f : G → ℝ, LowerSemicontinuous f ∧
      (∀ x, 0 ≤ f x ∧ f x ≤ 1) ∧ (∀ x ∈ interior U, f x = 1) ∧
      (∀ x, f x ≠ 0 → x ∈ U ^ 2) ∧ ∀ g x, |f (g * x) - f x| ≤ d g := by
  have h1 : (1 : G) ∈ interior U := mem_interior_iff_mem_nhds.mpr hn
  have : Nonempty (interior U) := ⟨⟨1, h1⟩⟩
  let u := fun x => max 0 (1 - d x)
  let F := fun (x : G) (y : interior U) => u (x * (y : G)⁻¹)
  let f := fun x => ⨆ y, F x y
  have hu (x : G) : u x ≤ 1 := max_le zero_le_one (sub_le_self _ (hd.nonneg x))
  have hb (x : G) : BddAbove (range (F x)) :=
    ⟨1, by rintro _ ⟨y, rfl⟩; exact hu _⟩
  have hle (x : G) (y : interior U) : F x y ≤ f x := le_ciSup (hb x) y
  have hnon (x : G) : 0 ≤ f x := (le_max_left _ _).trans (hle x ⟨1, h1⟩)
  have hone (x : G) : f x ≤ 1 := ciSup_le fun y => hu _
  have hstep (g x : G) : f x ≤ f (g * x) + d g := by
    refine ciSup_le fun y => ?_
    apply le_trans _ (add_le_add_left (hle (g * x) y) (d g))
    have h := hd.mul g (x * (y : G)⁻¹)
    rw [← mul_assoc g x] at h
    simp only [F, u]
    exact max_le (add_nonneg (le_max_left _ _) (hd.nonneg g))
      (by linarith only [h, le_max_right (0 : ℝ) (1 - d (g * x * (y : G)⁻¹))])
  refine ⟨f, ?_, fun x => ⟨hnon x, hone x⟩, ?_, ?_, ?_⟩
  · refine lowerSemicontinuous_iff_isOpen_preimage.mpr fun r => ?_
    have he : f ⁻¹' Ioi r = {z | r < u z} * interior U := by
      ext x
      change r < ⨆ y, F x y ↔ _
      rw [lt_ciSup_iff (hb x)]
      constructor
      · rintro ⟨y, hy⟩
        exact ⟨_, hy, y, y.property, inv_mul_cancel_right _ _⟩
      · rintro ⟨z, hz, y, hy, rfl⟩
        exact ⟨⟨y, hy⟩, by simpa [F] using (show r < u z from hz)⟩
    rw [he]
    exact isOpen_interior.mul_left
  · intro x hx
    exact le_antisymm (hone x) (by simpa [F, u, hd.one] using hle x ⟨x, hx⟩)
  · intro x hx
    obtain ⟨y, hy⟩ := (lt_ciSup_iff (hb x)).mp ((hnon x).lt_of_ne hx.symm)
    have hy' : d (x * (y : G)⁻¹) < 1 :=
      sub_pos.mp ((lt_max_iff.mp hy).resolve_left (lt_irrefl _))
    rw [sq]
    exact ⟨_, hd.small _ hy', y, interior_subset y.property, inv_mul_cancel_right _ _⟩
  · intro g x
    have hi := hstep g⁻¹ (g * x)
    rw [hd.inv, inv_mul_cancel_left] at hi
    exact abs_sub_le_iff.mpr ⟨by linarith, by linarith [hstep g x]⟩

variable [T2Space G] [MeasurableSpace G] [BorelSpace G]
    (μ : Measure G) [μ.IsHaarMeasure] {U : Set G}

omit [T2Space G] in
private theorem inner_eq_zero_of_far (hs : U⁻¹ = U) {u v : Lp ℂ 2 μ}
    {f g : G → ℂ} (hu : ⇑u =ᵐ[μ] f) (hv : ⇑v =ᵐ[μ] g)
    (hf : ∀ x, f x ≠ 0 → x ∈ U ^ 2) (hg : ∀ x, g x ≠ 0 → x ∈ U ^ 2)
    {a : G} (ha : a ∉ U ^ 4) : ⟪translation μ a u, v⟫ = 0 := by
  rw [L2.inner_def]
  apply integral_eq_zero_of_ae
  filter_upwards [translation_ae μ a hu, hv] with x hx hy
  rw [hx, hy, comp_apply]
  by_cases h : f (a⁻¹ * x) = 0
  · simp [h]
  by_cases h' : g x = 0
  · simp [h']
  have hi : (a⁻¹ * x)⁻¹ ∈ U ^ 2 := by
    have hh : (a⁻¹ * x)⁻¹ ∈ (U ^ 2)⁻¹ := by simpa using hf _ h
    rwa [← inv_pow, hs] at hh
  have hp := mul_mem_mul (hg x h') hi
  rw [← pow_add, mul_inv_rev, inv_inv, mul_inv_cancel_left] at hp
  exact (ha hp).elim

/-- The test vector `η` and bound `C` are independent of the length. The vector `v` depends
on it, and its translates vary in norm at the prescribed rate. Outside a fixed compact set,
these translates are orthogonal both to `v` and to `η`. -/
theorem exists_test_vectors (hU : IsCompact U) (hn : U ∈ 𝓝 (1 : G)) (hs : U⁻¹ = U) :
    ∃ (η : Lp ℂ 2 μ) (C : ℝ), η ≠ 0 ∧ 0 < C ∧
      ∀ d : G → ℝ, CutLength U d → ∃ v : Lp ℂ 2 μ, ‖v‖ ≤ C ∧
        ⟪v, η⟫ = ⟪η, η⟫ ∧ (∀ x, ‖translation μ x v - v‖ ≤ C * d x) ∧
        ∀ x ∉ U ^ 4, ⟪translation μ x v, η⟫ = 0 ∧ ⟪translation μ x v, v⟫ = 0 := by
  have h1 := mem_of_mem_nhds hn
  have hfin : μ (interior U) ≠ ⊤ :=
    (lt_of_le_of_lt (measure_mono interior_subset) hU.measure_lt_top).ne
  let η : Lp ℂ 2 μ := indicatorConstLp 2 isOpen_interior.measurableSet hfin (1 : ℂ)
  have hη : ⇑η =ᵐ[μ] (interior U).indicator (fun _ => (1 : ℂ)) := indicatorConstLp_coeFn
  have hnη : η ≠ 0 := by
    have hp : 0 < μ.real (interior U) :=
      ENNReal.toReal_pos (μ.measure_pos_of_mem_nhds (interior_mem_nhds.mpr hn)).ne' hfin
    apply norm_pos_iff.mp
    rw [show η = _ from rfl, norm_indicatorConstLp (by norm_num) ENNReal.ofNat_ne_top]
    exact mul_pos (by simp) (Real.rpow_pos_of_pos hp _)
  let I : Lp ℂ 2 μ := indicatorConstLp 2 (compact_set_pow hU 3).measurableSet
    (compact_set_pow hU 3).measure_lt_top.ne (1 : ℂ)
  have hI : ⇑I =ᵐ[μ] (U ^ 3).indicator (fun _ => (1 : ℂ)) := indicatorConstLp_coeFn
  refine ⟨η, 2 * ‖I‖ + 1, hnη, by positivity, fun d hd => ?_⟩
  obtain ⟨f, hf, hb, he, hsupport, hstep⟩ := exists_bump hn d hd
  let F : G → ℂ := Complex.ofReal ∘ f
  have hF (x : G) : F x ≠ 0 → x ∈ U ^ 2 := fun hx =>
    hsupport x (Complex.ofReal_ne_zero.mp hx)
  have h₃ (x : G) : F x ≠ 0 → x ∈ U ^ 3 := fun hx =>
    pow_subset_pow_right h1 (by decide : 2 ≤ 3) (hF _ hx)
  have hb' : ∀ᵐ x ∂μ, ‖F x‖ ≤ ‖I x‖ := by
    filter_upwards [hI] with x hx
    rw [hx]
    by_cases h : F x = 0
    · simp [h]
    rw [indicator_of_mem (h₃ x h), norm_one]
    simpa [F, Real.norm_eq_abs, abs_of_nonneg (hb x).1] using (hb x).2
  have hl : MemLp F 2 μ := (Lp.memLp I).mono
    (Complex.measurable_ofReal.comp hf.measurable).aestronglyMeasurable hb'
  let v := hl.toLp F
  have hv : ⇑v =ᵐ[μ] F := hl.coeFn_toLp
  have hle : ‖v‖ ≤ ‖I‖ := by
    apply Lp.norm_le_norm_of_ae_le
    filter_upwards [hv, hb'] with x hx h
    rwa [hx]
  refine ⟨v, by linarith [norm_nonneg I], ?_, ?_, ?_⟩
  · rw [L2.inner_def, L2.inner_def]
    apply integral_congr_ae
    filter_upwards [hv, hη] with x hx hy
    rw [hx, hy]
    by_cases h : x ∈ interior U
    · simp [h, F, he x h]
    · simp [h]
  · intro g
    by_cases hg : g ∈ U
    · have hh : ‖translation μ g v - v‖ ≤ d g * ‖I‖ := by
        apply Lp.norm_le_mul_norm_of_ae_le_mul
        filter_upwards [Lp.coeFn_sub (translation μ g v) v, translation_ae μ g hv, hv, hI]
          with x hx hx₁ hx₂ hx₃
        rw [hx, Pi.sub_apply, hx₁, hx₂, hx₃, comp_apply]
        by_cases h : x ∈ U ^ 3
        · rw [indicator_of_mem h, norm_one, mul_one]
          simpa [F, ← Complex.ofReal_sub, Real.norm_eq_abs, hd.inv] using hstep g⁻¹ x
        have hzero : F x = 0 := by_contra fun e => h (h₃ _ e)
        have hzero' : F (g⁻¹ * x) = 0 := by
          by_contra e
          apply h
          simpa [← pow_succ'] using mul_mem_mul hg (hF _ e)
        simp [h, hzero, hzero']
      rw [mul_comm (d g)] at hh
      exact hh.trans (mul_le_mul_of_nonneg_right (by linarith [norm_nonneg I]) (hd.nonneg g))
    · have h := norm_sub_le (translation μ g v) v
      rw [translation_norm] at h
      have h' : 1 ≤ d g := le_of_not_gt (mt (hd.small g) hg)
      exact h.trans (le_trans (by linarith : ‖v‖ + ‖v‖ ≤ 2 * ‖I‖ + 1)
        (le_mul_of_one_le_right (by positivity) h'))
  · intro x hx
    refine ⟨inner_eq_zero_of_far μ hs hv hη hF ?_ hx,
      inner_eq_zero_of_far μ hs hv hv hF hF hx⟩
    intro y hy
    apply subset_pow h1 (by decide : 2 ≠ 0)
    exact interior_subset (by_contra fun h => hy (indicator_of_notMem h _))

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
