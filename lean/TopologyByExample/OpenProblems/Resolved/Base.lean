/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.MeasureTheory.Measure.SeparableMeasure
public import Mathlib.MeasureTheory.Function.LpSpace.Indicator
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# The measure ring with values in a discrete field

A field `F` with the trivial norm gives rise to the ring of measurable functions from the unit
interval to `F`, modulo null sets, normed by the measure of the support. It is a separable
Banach space over `F` in which every element has norm at most one, and multiplication does not
increase the norm. The indicator functions of initial intervals form an isometric copy of the unit
interval.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function MeasureTheory Topology TopologicalSpace
open scoped ENNReal

namespace TopologyByExample.SharpGraphs

/-- The norm of a field is trivial if all nonzero elements have norm one. -/
class TrivialNorm (F : Type) [NormedField F] : Prop where
  /-- Nonzero elements have norm one. -/
  norm_eq_one : ∀ x : F, x ≠ 0 → ‖x‖ = 1

/-- Lebesgue measure on the half-open unit interval. -/
abbrev unitMeasure : Measure ℝ := volume.restrict (Ioc 0 1)

variable (F : Type) [NormedField F]

/-- Measurable functions from the unit interval to `F` modulo null sets. -/
def Base : Type := Lp F 1 unitMeasure

namespace Base

private instance : Fact ((1 : ℝ≥0∞) ≠ ∞) := ⟨ENNReal.one_ne_top⟩

instance : NormedAddCommGroup (Base F) := inferInstanceAs (NormedAddCommGroup (Lp F 1 unitMeasure))
instance : NormedSpace F (Base F) := inferInstanceAs (NormedSpace F (Lp F 1 unitMeasure))
instance [CompleteSpace F] : CompleteSpace (Base F) :=
  inferInstanceAs (CompleteSpace (Lp F 1 unitMeasure))
instance [SeparableSpace F] : SecondCountableTopology (Base F) :=
  inferInstanceAs (SecondCountableTopology (Lp F 1 unitMeasure))

variable {F}

/-- A representative of an element. -/
private def fn (r : Base F) : ℝ → F := ((show Lp F 1 unitMeasure from r) : ℝ → F)

private theorem ext' {r s : Base F} (h : fn r =ᵐ[unitMeasure] fn s) : r = s := Lp.ext h

private theorem fn_add (r s : Base F) : fn (r + s) =ᵐ[unitMeasure] fun x ↦ fn r x + fn s x :=
  Lp.coeFn_add _ _

private theorem fn_sub (r s : Base F) : fn (r - s) =ᵐ[unitMeasure] fun x ↦ fn r x - fn s x :=
  Lp.coeFn_sub _ _

private theorem fn_smul (c : F) (r : Base F) : fn (c • r) =ᵐ[unitMeasure] fun x ↦ c * fn r x :=
  Lp.coeFn_smul c _

private theorem fn_zero : fn (0 : Base F) =ᵐ[unitMeasure] fun _ ↦ 0 := Lp.coeFn_zero _ _ _

/-- The indicator function of the points up to `t`. -/
def upTo (t : ℝ) : Base F :=
  (indicatorConstLp (μ := unitMeasure) 1 (measurableSet_Iic (a := t)) (measure_ne_top _ _) (1 : F) :
    Lp F 1 unitMeasure)

private theorem fn_upTo (t : ℝ) :
    fn (upTo t : Base F) =ᵐ[unitMeasure] (Iic t).indicator fun _ ↦ (1 : F) :=
  indicatorConstLp_coeFn

theorem upTo_zero : (upTo 0 : Base F) = 0 := by
  apply ext'
  filter_upwards [fn_upTo (F := F) 0, fn_zero (F := F),
    ae_restrict_mem (measurableSet_Ioc (a := (0 : ℝ)) (b := 1))] with x h1 h2 hx
  rw [h1, h2]
  exact indicator_of_notMem (not_le.mpr hx.1 : x ∉ Iic (0 : ℝ)) _

private theorem norm_sub_of_le {s t : ℝ} (hs : 0 ≤ s) (h : s ≤ t) (ht : t ≤ 1) :
    ‖(upTo t : Base F) - upTo s‖ = t - s := by
  let ind : Lp F 1 unitMeasure := indicatorConstLp (μ := unitMeasure) 1
      (measurableSet_Ioc (a := s) (b := t)) (measure_ne_top _ _) (1 : F)
  have e : (upTo t : Base F) - upTo s = (show Base F from ind) := by
    apply ext'
    have h3 : fn (show Base F from ind) =ᵐ[unitMeasure] (Ioc s t).indicator fun _ ↦ (1 : F) :=
      indicatorConstLp_coeFn
    filter_upwards [fn_sub (upTo t : Base F) (upTo s), fn_upTo (F := F) t, fn_upTo (F := F) s,
      h3] with x h0 h1 h2 h3
    rw [h0, h1, h2, h3]
    by_cases hx : x ≤ s
    · simp [hx, hx.trans h]
    · by_cases hx' : x ≤ t <;> simp [hx, hx', not_le.mp hx]
  rw [e]
  refine (norm_indicatorConstLp (μ := unitMeasure) (p := 1) one_ne_zero ENNReal.one_ne_top).trans ?_
  have hsub : Ioc s t ∩ Ioc 0 1 = Ioc s t :=
    inter_eq_left.mpr fun x hx ↦ ⟨hs.trans_lt hx.1, hx.2.trans ht⟩
  simp [Measure.real, Measure.restrict_apply, hsub, h]

/-- The indicators of initial intervals form an isometric copy of the unit interval. -/
theorem norm_upTo_sub {s t : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1) :
    ‖(upTo s : Base F) - upTo t‖ = |s - t| := by
  rcases le_total s t with h | h
  · rw [norm_sub_rev, norm_sub_of_le hs.1 h ht.2, abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr h)]
  · rw [norm_sub_of_le ht.1 h hs.2, abs_of_nonneg (sub_nonneg.mpr h)]

variable [TrivialNorm F]

private theorem norm_le_one' (x : F) : ‖x‖ ≤ 1 := by
  by_cases h : x = 0
  · simp [h]
  · exact (TrivialNorm.norm_eq_one x h).le

private theorem memLp_mul (r s : Base F) : MemLp (fun x ↦ fn r x * fn s x) 1 unitMeasure := by
  refine (Lp.memLp (show Lp F 1 unitMeasure from s)).of_le
    ((Lp.aestronglyMeasurable (show Lp F 1 unitMeasure from r)).mul
      (Lp.aestronglyMeasurable (show Lp F 1 unitMeasure from s)))
    (Filter.Eventually.of_forall fun x ↦ ?_)
  rw [norm_mul]
  exact mul_le_of_le_one_left (norm_nonneg _) (norm_le_one' _)

private def mulFun (r s : Base F) : Base F := ((memLp_mul r s).toLp _ : Lp F 1 unitMeasure)

private theorem fn_mulFun (r s : Base F) : fn (mulFun r s) =ᵐ[unitMeasure]
    fun x ↦ fn r x * fn s x :=
  (memLp_mul r s).coeFn_toLp

/-- Pointwise multiplication as a bilinear map. -/
@[no_expose] def mul : Base F →ₗ[F] Base F →ₗ[F] Base F :=
  LinearMap.mk₂ F mulFun
    (fun r r' s ↦ by
      apply ext'
      filter_upwards [fn_mulFun (r + r') s, fn_add (mulFun r s) (mulFun r' s), fn_add r r',
        fn_mulFun r s, fn_mulFun r' s] with x h1 h2 h3 h4 h5
      rw [h1, h2, h3, h4, h5, add_mul])
    (fun c r s ↦ by
      apply ext'
      filter_upwards [fn_mulFun (c • r) s, fn_smul c (mulFun r s), fn_smul c r,
        fn_mulFun r s] with x h1 h2 h3 h4
      rw [h1, h2, h3, h4, mul_assoc])
    (fun r s s' ↦ by
      apply ext'
      filter_upwards [fn_mulFun r (s + s'), fn_add (mulFun r s) (mulFun r s'), fn_add s s',
        fn_mulFun r s, fn_mulFun r s'] with x h1 h2 h3 h4 h5
      rw [h1, h2, h3, h4, h5, mul_add])
    (fun c r s ↦ by
      apply ext'
      filter_upwards [fn_mulFun r (c • s), fn_smul c (mulFun r s), fn_smul c s,
        fn_mulFun r s] with x h1 h2 h3 h4
      rw [h1, h2, h3, h4, mul_left_comm])

private theorem fn_mul (r s : Base F) : fn (mul r s) =ᵐ[unitMeasure] fun x ↦ fn r x * fn s x :=
  fn_mulFun _ _

theorem mul_comm (r s : Base F) : mul r s = mul s r := by
  apply ext'
  filter_upwards [fn_mul r s, fn_mul s r] with x h1 h2
  rw [h1, h2, _root_.mul_comm]

theorem norm_mul_le_right (r s : Base F) : ‖mul r s‖ ≤ ‖s‖ := by
  refine Lp.norm_le_norm_of_ae_le (E := F) (F := F) (p := 1) (μ := unitMeasure) ?_
  filter_upwards [fn_mul r s] with x h
  refine (congrArg norm h).trans_le ?_
  rw [norm_mul]
  exact mul_le_of_le_one_left (norm_nonneg _) (norm_le_one' _)

theorem norm_mul_le_left (r s : Base F) : ‖mul r s‖ ≤ ‖r‖ :=
  mul_comm r s ▸ norm_mul_le_right s r

theorem one_mul (r : Base F) : mul (upTo 1) r = r := by
  apply ext'
  filter_upwards [fn_mul (upTo 1) r, fn_upTo (F := F) 1,
    ae_restrict_mem (measurableSet_Ioc (a := (0 : ℝ)) (b := 1))] with x h h' hx
  rw [h, h', indicator_of_mem (show x ∈ Iic (1 : ℝ) from hx.2), _root_.one_mul]

theorem upTo_mul_self (t : ℝ) : mul (upTo t) (upTo t) = (upTo t : Base F) := by
  apply ext'
  filter_upwards [fn_mul (upTo t : Base F) (upTo t), fn_upTo (F := F) t] with x h h'
  rw [h, h']
  by_cases hx : x ≤ t <;> simp [hx]

omit [TrivialNorm F] in
theorem norm_upTo {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : ‖(upTo t : Base F)‖ = t := by
  have := norm_upTo_sub (F := F) (s := t) ht (left_mem_Icc.mpr zero_le_one)
  rwa [upTo_zero, sub_zero, sub_zero, abs_of_nonneg ht.1] at this

theorem norm_le_one (r : Base F) : ‖r‖ ≤ 1 := by
  have := norm_mul_le_left (upTo 1) r
  rwa [one_mul, norm_upTo (right_mem_Icc.mpr zero_le_one)] at this

theorem norm_smul_eq {c : F} (hc : c ≠ 0) (r : Base F) : ‖c • r‖ = ‖r‖ := by
  rw [norm_smul, TrivialNorm.norm_eq_one c hc, _root_.one_mul]

end Base

end TopologyByExample.SharpGraphs
