/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
public import Mathlib.Analysis.Complex.Exponential
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# The irrational winding line on the 2-torus

`TopologyByExample.IrrationalWindingLine` is `ℝ` equipped with the topology induced by the
injective homomorphism
`φ : ℝ → ℂ × ℂ`, `t ↦ (exp (2π i t), exp (2π i √2 t))`.

## Main results

* `TopologyByExample.IrrationalWindingLine.admitsTopologicalGroupStructure`
* `TopologyByExample.IrrationalWindingLine.homogeneousSpace`
* `TopologyByExample.IrrationalWindingLine.injectivelyPathConnectedSpace`,
  `TopologyByExample.IrrationalWindingLine.t2Space` and
  `TopologyByExample.IrrationalWindingLine.arcConnectedSpace`
* `TopologyByExample.IrrationalWindingLine.not_locallyConnectedSpace`
* `TopologyByExample.IrrationalWindingLine.not_locallyPathConnectedSpace`
* `TopologyByExample.IrrationalWindingLine.not_locallyInjectivelyPathConnectedSpace`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. The Hausdorff property and arc
connectedness with embedded arcs were added by Claude Opus 5.5 (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Complex Real

namespace TopologyByExample

/-- The irrational winding line: underlying additive group `ℝ`, with the topology induced by
`t ↦ (exp (2π i t), exp (2π i √2 t)) ∈ ℂ × ℂ`. -/
def IrrationalWindingLine : Type := ℝ

namespace IrrationalWindingLine

/-- View a point of `IrrationalWindingLine` as a real number. -/
def toReal (t : IrrationalWindingLine) : ℝ := t

/-- View a real number as a point of `IrrationalWindingLine`. -/
def ofReal (r : ℝ) : IrrationalWindingLine := r

@[simp] theorem toReal_ofReal (r : ℝ) : (ofReal r).toReal = r := rfl

/-- The exponential map `t ↦ (exp (2π i t), exp (2π i √2 t))` into `ℂ × ℂ`. -/
noncomputable def windingMap (t : IrrationalWindingLine) : ℂ × ℂ :=
  (Complex.exp (2 * (Real.pi : ℂ) * Complex.I * (t.toReal : ℂ)),
   Complex.exp (2 * (Real.pi : ℂ) * Complex.I * ((Real.sqrt 2 * t.toReal : ℝ) : ℂ)))

private theorem continuous_windingMap_real :
    Continuous (fun t : ℝ ↦ windingMap (ofReal t)) := by
  refine Continuous.prodMk ?_ ?_
  · exact Complex.continuous_exp.comp (continuous_const.mul Complex.continuous_ofReal)
  · exact Complex.continuous_exp.comp
      (continuous_const.mul (Complex.continuous_ofReal.comp (continuous_const.mul continuous_id)))

instance : AddCommGroup IrrationalWindingLine := show AddCommGroup ℝ from inferInstance

@[simp] theorem toReal_zero : (0 : IrrationalWindingLine).toReal = 0 := rfl

@[simp] theorem toReal_add (x y : IrrationalWindingLine) :
    (x + y).toReal = x.toReal + y.toReal := rfl

@[simp] theorem toReal_neg (x : IrrationalWindingLine) : (-x).toReal = -x.toReal := rfl

@[simp] theorem windingMap_zero : windingMap 0 = (1, 1) := by
  simp [windingMap]

noncomputable instance : TopologicalSpace IrrationalWindingLine :=
  TopologicalSpace.induced windingMap inferInstance

/-- `IrrationalWindingLine` is a topological additive group. -/
instance : IsTopologicalAddGroup IrrationalWindingLine where
  continuous_add := by
    change Continuous (fun p : IrrationalWindingLine × IrrationalWindingLine ↦ p.1 + p.2)
    rw [continuous_induced_rng]
    have heq : (windingMap ∘ fun p : IrrationalWindingLine × IrrationalWindingLine ↦ p.1 + p.2) =
        fun p ↦ ((windingMap p.1).1 * (windingMap p.2).1,
                 (windingMap p.1).2 * (windingMap p.2).2) := by
      ext p <;> simp only [Function.comp_apply, windingMap, toReal_add, ← Complex.exp_add]
      · congr 1; push_cast; ring
      · congr 1; push_cast; ring
    rw [heq]
    have hwm : Continuous windingMap := continuous_induced_dom
    have h1 : Continuous (fun p : IrrationalWindingLine × IrrationalWindingLine ↦
        windingMap p.1) := hwm.comp continuous_fst
    have h2 : Continuous (fun p : IrrationalWindingLine × IrrationalWindingLine ↦
        windingMap p.2) := hwm.comp continuous_snd
    exact ((continuous_fst.comp h1).mul (continuous_fst.comp h2)).prodMk
      ((continuous_snd.comp h1).mul (continuous_snd.comp h2))
  continuous_neg := by
    change Continuous (fun x : IrrationalWindingLine ↦ -x)
    rw [continuous_induced_rng]
    have heq : (windingMap ∘ fun x : IrrationalWindingLine ↦ -x) =
        fun x ↦ ((windingMap x).1⁻¹, (windingMap x).2⁻¹) := by
      ext x <;> simp only [Function.comp_apply, windingMap, toReal_neg, ← Complex.exp_neg]
      · congr 1; push_cast; ring
      · congr 1; push_cast; ring
    rw [heq]
    have hwm : Continuous windingMap := continuous_induced_dom
    have h1 : Continuous (fun x : IrrationalWindingLine ↦ (windingMap x).1) :=
      continuous_fst.comp hwm
    have h2 : Continuous (fun x : IrrationalWindingLine ↦ (windingMap x).2) :=
      continuous_snd.comp hwm
    exact (h1.inv₀ fun x ↦ Complex.exp_ne_zero _).prodMk (h2.inv₀ fun x ↦ Complex.exp_ne_zero _)

/-- `IrrationalWindingLine` admits a topological group structure. -/
theorem admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure IrrationalWindingLine := by
  let g : Group IrrationalWindingLine :=
    { mul := (· + ·)
      one := 0
      inv := (- ·)
      mul_assoc := add_assoc
      one_mul := zero_add
      mul_one := add_zero
      inv_mul_cancel := neg_add_cancel }
  refine ⟨g, ?_⟩
  exact
    { continuous_mul := continuous_add
      continuous_inv := continuous_neg }

/-- The winding map is injective, since `√2` is irrational, so `IrrationalWindingLine` is
Hausdorff. -/
instance t2Space : T2Space IrrationalWindingLine := by
  refine T2Space.of_injective_continuous (f := windingMap) ?_ continuous_induced_dom
  intro s t h
  simp only [windingMap, Prod.mk.injEq] at h
  obtain ⟨k, hk⟩ := Complex.exp_eq_exp_iff_exists_int.1 h.1
  obtain ⟨m, hm⟩ := Complex.exp_eq_exp_iff_exists_int.1 h.2
  have hπ : (2 * (Real.pi : ℂ) * Complex.I) ≠ 0 := by simp [Real.pi_ne_zero, Complex.I_ne_zero]
  have e1 : ((s.toReal : ℝ) : ℂ) = ((t.toReal + k : ℝ) : ℂ) := by
    apply mul_left_cancel₀ hπ; push_cast; rw [hk]; ring
  have e2 : ((Real.sqrt 2 * s.toReal : ℝ) : ℂ) = ((Real.sqrt 2 * t.toReal + m : ℝ) : ℂ) := by
    apply mul_left_cancel₀ hπ; push_cast at hm ⊢; rw [hm]; ring
  have e1' := Complex.ofReal_injective e1
  have e2' := Complex.ofReal_injective e2
  by_contra hne
  have hk0 : k ≠ 0 := by
    rintro rfl
    exact hne (show s.toReal = t.toReal by simpa using e1')
  exact (irrational_sqrt_two.mul_intCast hk0).ne_int m (by rw [e1'] at e2'; linarith)

/-- `IrrationalWindingLine` is homogeneous (every topological group is homogeneous). -/
theorem homogeneousSpace : HomogeneousSpace IrrationalWindingLine where
  out x y := ⟨Homeomorph.addRight (y - x), by simp⟩

/-- `IrrationalWindingLine` is arc connected: linear segments in `ℝ` give continuous injective
paths in `IrrationalWindingLine`. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace IrrationalWindingLine where
  exists_injective_path x y hxy := by
    let x' : ℝ := x
    let y' : ℝ := y
    let f : unitInterval → IrrationalWindingLine :=
      fun t ↦ ofReal ((1 - (t : ℝ)) * x' + (t : ℝ) * y')
    have hf_std : Continuous (fun t : unitInterval ↦ (1 - (t : ℝ)) * x' + (t : ℝ) * y') :=
      ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
        (continuous_subtypeVal.mul continuous_const)
    have hf : Continuous f := by
      rw [continuous_induced_rng]
      exact continuous_windingMap_real.comp hf_std
    refine ⟨⟨⟨f, hf⟩, by change (1 - (0 : ℝ)) * x' + (0 : ℝ) * y' = x'; ring,
      by change (1 - (1 : ℝ)) * x' + (1 : ℝ) * y' = y'; ring⟩, ?_⟩
    intro s t hst
    apply Subtype.ext
    have h1 : ((s : ℝ) - (t : ℝ)) * (y' - x') = 0 := by
      have : (1 - (s : ℝ)) * x' + (s : ℝ) * y' =
          (1 - (t : ℝ)) * x' + (t : ℝ) * y' := hst
      linarith
    rcases mul_eq_zero.1 h1 with hst' | hyx
    · linarith
    · exact (hxy (by change x' = y'; linarith)).elim

/-- `IrrationalWindingLine` is arc connected. -/
theorem arcConnectedSpace : ArcConnectedSpace IrrationalWindingLine :=
  have := injectivelyPathConnectedSpace
  .of_injectivelyPathConnectedSpace

/-- Pigeonhole lemma: for any `δ > 0`, there is a positive integer `n ≥ 1` such that
`√2 · n` is within `δ` of an integer. -/
private theorem exists_pos_nat_near_int {δ : ℝ} (hδ : 0 < δ) :
    ∃ n : ℕ, 0 < n ∧ ∃ m : ℤ, |Real.sqrt 2 * (n : ℝ) - (m : ℝ)| < δ := by
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / δ)
  have hNpos : 0 < N := by
    by_contra h
    have h0 : N = 0 := Nat.eq_zero_of_not_pos h
    subst h0
    have : (0 : ℝ) < 1 / δ := by positivity
    linarith
  let box : Fin (N + 1) → Fin N := fun k ↦
    ⟨min (N - 1) ⌊(N : ℝ) * Int.fract (Real.sqrt 2 * (k.val : ℝ))⌋₊, by omega⟩
  have hnotinj : ¬ Function.Injective box := by
    intro hinj
    have := Fintype.card_le_of_injective box hinj
    simp at this
  rw [Function.Injective] at hnotinj
  push Not at hnotinj
  obtain ⟨i, j, hij, hne⟩ := hnotinj
  wlog hlt : i.val < j.val generalizing i j
  · exact this j i hij.symm hne.symm (lt_of_le_of_ne (not_lt.1 hlt) (fun h ↦ hne (Fin.ext h.symm)))
  have hfract_lt : ∀ k : Fin (N + 1),
      ⌊(N : ℝ) * Int.fract (Real.sqrt 2 * (k.val : ℝ))⌋₊ < N := fun k ↦ by
    have h1 : Int.fract (Real.sqrt 2 * (k.val : ℝ)) < 1 := Int.fract_lt_one _
    have h2 : (N : ℝ) * Int.fract (Real.sqrt 2 * (k.val : ℝ)) < (N : ℝ) := by
      have hN' : (0 : ℝ) < N := Nat.cast_pos.2 hNpos
      nlinarith
    exact Nat.floor_lt' (by positivity) |>.2 h2
  have hfloor_eq : ⌊(N : ℝ) * Int.fract (Real.sqrt 2 * (i.val : ℝ))⌋₊ =
      ⌊(N : ℝ) * Int.fract (Real.sqrt 2 * (j.val : ℝ))⌋₊ := by
    have h1 := congrArg Fin.val hij
    simp only [box] at h1
    have hi : ⌊(N : ℝ) * Int.fract (Real.sqrt 2 * (i.val : ℝ))⌋₊ ≤ N - 1 :=
      Nat.le_sub_one_of_lt (hfract_lt i)
    have hj : ⌊(N : ℝ) * Int.fract (Real.sqrt 2 * (j.val : ℝ))⌋₊ ≤ N - 1 :=
      Nat.le_sub_one_of_lt (hfract_lt j)
    omega
  have hdiff : |(N : ℝ) * Int.fract (Real.sqrt 2 * (j.val : ℝ)) -
      (N : ℝ) * Int.fract (Real.sqrt 2 * (i.val : ℝ))| < 1 := by
    have hnonneg_i : 0 ≤ (N : ℝ) * Int.fract (Real.sqrt 2 * (i.val : ℝ)) :=
      mul_nonneg (Nat.cast_nonneg N) (Int.fract_nonneg _)
    have hnonneg_j : 0 ≤ (N : ℝ) * Int.fract (Real.sqrt 2 * (j.val : ℝ)) :=
      mul_nonneg (Nat.cast_nonneg N) (Int.fract_nonneg _)
    have hi1 := Nat.floor_le hnonneg_i
    have hi2 := Nat.lt_floor_add_one ((N : ℝ) * Int.fract (Real.sqrt 2 * (i.val : ℝ)))
    have hj1 := Nat.floor_le hnonneg_j
    have hj2 := Nat.lt_floor_add_one ((N : ℝ) * Int.fract (Real.sqrt 2 * (j.val : ℝ)))
    rw [hfloor_eq] at hi1 hi2
    rw [abs_lt]
    constructor <;> linarith
  have hNposR : (0 : ℝ) < N := Nat.cast_pos.2 hNpos
  have hfract_diff : |Int.fract (Real.sqrt 2 * (j.val : ℝ)) -
      Int.fract (Real.sqrt 2 * (i.val : ℝ))| < δ := by
    have h1 : (N : ℝ) * |Int.fract (Real.sqrt 2 * (j.val : ℝ)) -
        Int.fract (Real.sqrt 2 * (i.val : ℝ))| < 1 := by
      rw [← abs_of_pos hNposR, ← abs_mul, mul_sub]
      exact hdiff
    have h2 : |Int.fract (Real.sqrt 2 * (j.val : ℝ)) -
        Int.fract (Real.sqrt 2 * (i.val : ℝ))| < 1 / (N : ℝ) := by
      rwa [lt_div_iff₀' hNposR]
    have h3 : 1 / (N : ℝ) < δ := by
      rw [div_lt_iff₀ hNposR]
      have : 1 < (N : ℝ) * δ := by rwa [div_lt_iff₀ hδ] at hN
      linarith
    exact h2.trans h3
  refine ⟨j.val - i.val, Nat.sub_pos_of_lt hlt,
    ⌊Real.sqrt 2 * (j.val : ℝ)⌋ - ⌊Real.sqrt 2 * (i.val : ℝ)⌋, ?_⟩
  have hcast : ((j.val - i.val : ℕ) : ℝ) = (j.val : ℝ) - (i.val : ℝ) := Nat.cast_sub hlt.le
  rw [hcast]
  have heq : Real.sqrt 2 * ((j.val : ℝ) - (i.val : ℝ)) -
      ((⌊Real.sqrt 2 * (j.val : ℝ)⌋ - ⌊Real.sqrt 2 * (i.val : ℝ)⌋ : ℤ) : ℝ) =
      Int.fract (Real.sqrt 2 * (j.val : ℝ)) - Int.fract (Real.sqrt 2 * (i.val : ℝ)) := by
    simp only [Int.fract, Int.cast_sub]
    ring
  rw [heq]
  exact hfract_diff

private theorem arg_exp_mul_I_sub (x : ℝ) :
    ∃ k : ℤ, Complex.arg (Complex.exp (2 * (Real.pi : ℂ) * Complex.I * (x : ℂ))) =
      2 * Real.pi * (x - (k : ℝ)) := by
  have heq : 2 * (Real.pi : ℂ) * Complex.I * (x : ℂ) = ((2 * Real.pi * x : ℝ) : ℂ) * Complex.I := by
    push_cast; ring
  rw [heq, Complex.arg_exp_mul_I]
  have htwo_pi : (0 : ℝ) < 2 * Real.pi := by positivity
  refine ⟨toIocDiv htwo_pi (-Real.pi) (2 * Real.pi * x), ?_⟩
  have hdiv := toIocMod_add_toIocDiv_zsmul htwo_pi (-Real.pi) (2 * Real.pi * x)
  rw [zsmul_eq_mul] at hdiv
  linarith

/-- `IrrationalWindingLine` is not locally connected: on the open neighbourhood `U` where both
coordinates have positive real part, `t ↦ arg (exp (2π i √2 t)) - √2 * arg (exp (2π i t))` is
continuous and valued in the countable set `{2π(b - √2 a) | a, b : ℤ}`, yet `V` contains
arbitrarily large integer points `t = n` where this function is nonzero. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace IrrationalWindingLine := by
  intro hlc
  let H : Set ℂ := {z : ℂ | 0 < z.re}
  have hHo : IsOpen H := isOpen_lt continuous_const Complex.continuous_re
  let U : Set IrrationalWindingLine := windingMap ⁻¹' (H ×ˢ H)
  have hUo : IsOpen U := (hHo.prod hHo).preimage continuous_induced_dom
  have h0U : (0 : IrrationalWindingLine) ∈ U := by
    change windingMap 0 ∈ H ×ˢ H
    simp [H]
  obtain ⟨V, ⟨hVo, h0V, hVc⟩, hVU⟩ := (hlc.open_connected_basis 0).mem_iff.1 (hUo.mem_nhds h0U)
  have hVnhds : V ∈ 𝓝 (0 : IrrationalWindingLine) := hVo.mem_nhds h0V
  rw [nhds_induced] at hVnhds
  obtain ⟨W, hWnhds, hWV⟩ := hVnhds
  rw [Metric.mem_nhds_iff] at hWnhds
  obtain ⟨ε, hεpos, hεsub⟩ := hWnhds
  -- Choose `δ > 0` small enough that `|r| < δ → ‖exp (2π i r) - 1‖ < ε` and `δ ≤ 1 / 4`.
  have hcont_at : ContinuousAt
      (fun r : ℝ ↦ Complex.exp (2 * (Real.pi : ℂ) * Complex.I * (r : ℂ))) 0 :=
    (Complex.continuous_exp.comp (continuous_const.mul Complex.continuous_ofReal)).continuousAt
  have hball := Metric.continuousAt_iff.1 hcont_at ε hεpos
  obtain ⟨δ₀, hδ₀pos, hδ₀⟩ := hball
  let δ : ℝ := min δ₀ (1 / 4)
  have hδpos : 0 < δ := lt_min hδ₀pos (by norm_num)
  obtain ⟨n, hn_pos, m, hm_lt⟩ := exists_pos_nat_near_int hδpos
  have hm_lt_δ₀ : |Real.sqrt 2 * (n : ℝ) - (m : ℝ)| < δ₀ := hm_lt.trans_le (min_le_left _ _)
  have hm_lt_quarter : |Real.sqrt 2 * (n : ℝ) - (m : ℝ)| < 1 / 4 :=
    hm_lt.trans_le (min_le_right _ _)
  have hn_in_V : ofReal (n : ℝ) ∈ V := by
    apply hWV
    apply hεsub
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    refine ⟨?_, ?_⟩
    · have h1 : Complex.exp (2 * (Real.pi : ℂ) * Complex.I * ((n : ℝ) : ℂ)) = 1 := by
        have : 2 * (Real.pi : ℂ) * Complex.I * ((n : ℝ) : ℂ) =
            (n : ℕ) * (2 * (Real.pi : ℂ) * Complex.I) := by
          push_cast; ring
        rw [this, Complex.exp_natCast_mul, Complex.exp_two_pi_mul_I, one_pow]
      rw [windingMap_zero]
      dsimp only [windingMap, toReal_ofReal]
      rw [h1]
      simpa using hεpos
    · have h2 : Complex.exp
          (2 * (Real.pi : ℂ) * Complex.I * ((Real.sqrt 2 * (n : ℝ) : ℝ) : ℂ)) =
          Complex.exp
            (2 * (Real.pi : ℂ) * Complex.I *
              ((Real.sqrt 2 * (n : ℝ) - (m : ℝ) : ℝ) : ℂ)) := by
        have hsum : 2 * (Real.pi : ℂ) * Complex.I * ((Real.sqrt 2 * (n : ℝ) : ℝ) : ℂ) =
            2 * (Real.pi : ℂ) * Complex.I *
              ((Real.sqrt 2 * (n : ℝ) - (m : ℝ) : ℝ) : ℂ) +
            (m : ℂ) * (2 * (Real.pi : ℂ) * Complex.I) := by
          push_cast; ring
        rw [hsum, Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]
      have hdist := hδ₀ (show dist (Real.sqrt 2 * (n : ℝ) - (m : ℝ)) 0 < δ₀ by
        simpa [Real.dist_eq] using hm_lt_δ₀)
      rw [windingMap_zero]
      dsimp only [windingMap, toReal_ofReal]
      rw [h2]
      simpa using hdist
  -- Define `ψ : IrrationalWindingLine → ℝ` via `Complex.arg` on `U`.
  let ψ : IrrationalWindingLine → ℝ := fun t ↦
    Complex.arg (windingMap t).2 - Real.sqrt 2 * Complex.arg (windingMap t).1
  have harg_cont : ContinuousOn Complex.arg H := fun z hz ↦
    (Complex.continuousAt_arg (Or.inl hz)).continuousWithinAt
  have hψ_cont : ContinuousOn ψ U := by
    have h1 : ContinuousOn (fun t : IrrationalWindingLine ↦ Complex.arg (windingMap t).2) U :=
      harg_cont.comp (continuous_snd.comp continuous_induced_dom).continuousOn fun t ht ↦ ht.2
    have h2 : ContinuousOn (fun t : IrrationalWindingLine ↦ Complex.arg (windingMap t).1) U :=
      harg_cont.comp (continuous_fst.comp continuous_induced_dom).continuousOn fun t ht ↦ ht.1
    exact h1.sub (continuousOn_const.mul h2)
  have hψ_conn : IsPreconnected (ψ '' V) :=
    hVc.isPreconnected.image ψ (hψ_cont.mono hVU)
  let S : Set ℝ := ⋃ (a : ℤ) (b : ℤ), {2 * Real.pi * (Real.sqrt 2 * (a : ℝ) - (b : ℝ))}
  have hS_count : S.Countable :=
    countable_iUnion fun _ ↦ countable_iUnion fun _ ↦ countable_singleton _
  have hψ_mem : ∀ t : IrrationalWindingLine, ψ t ∈ S := fun t ↦ by
    obtain ⟨a, ha⟩ := arg_exp_mul_I_sub t.toReal
    obtain ⟨b, hb⟩ := arg_exp_mul_I_sub (Real.sqrt 2 * t.toReal)
    refine mem_iUnion.2 ⟨a, mem_iUnion.2 ⟨b, mem_singleton_iff.2 ?_⟩⟩
    dsimp [ψ, windingMap]
    rw [ha, hb]
    ring
  have hsub_S : ψ '' V ⊆ S := by rintro _ ⟨t, -, rfl⟩; exact hψ_mem t
  have hψ_eq : ψ (ofReal (n : ℝ)) = ψ 0 := by
    by_contra hne
    have hIcc_uncount : ∀ {x y : ℝ}, x < y → ¬ (Set.Icc x y).Countable := by
      intro x y hxy hc
      have hcard : Cardinal.mk (Set.Icc x y) ≤ Cardinal.aleph0 :=
        Cardinal.le_aleph0_iff_set_countable.2 hc
      rw [Cardinal.mk_Icc_real hxy] at hcard
      exact not_lt_of_ge hcard Cardinal.aleph0_lt_continuum
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact hIcc_uncount hlt (hS_count.mono ((hψ_conn.Icc_subset
        ⟨ofReal (n : ℝ), hn_in_V, rfl⟩ ⟨0, h0V, rfl⟩).trans hsub_S))
    · exact hIcc_uncount hgt (hS_count.mono ((hψ_conn.Icc_subset
        ⟨0, h0V, rfl⟩ ⟨ofReal (n : ℝ), hn_in_V, rfl⟩).trans hsub_S))
  have hψ0 : ψ 0 = 0 := by simp [ψ]
  have hψn : ψ (ofReal (n : ℝ)) = 2 * Real.pi * (Real.sqrt 2 * (n : ℝ) - (m : ℝ)) := by
    have h1 : Complex.exp (2 * (Real.pi : ℂ) * Complex.I * ((n : ℝ) : ℂ)) = 1 := by
      have : 2 * (Real.pi : ℂ) * Complex.I * ((n : ℝ) : ℂ) =
          (n : ℕ) * (2 * (Real.pi : ℂ) * Complex.I) := by
        push_cast; ring
      rw [this, Complex.exp_natCast_mul, Complex.exp_two_pi_mul_I, one_pow]
    have h2 : Complex.exp (2 * (Real.pi : ℂ) * Complex.I * ((Real.sqrt 2 * (n : ℝ) : ℝ) : ℂ)) =
        Complex.exp (((2 * Real.pi * (Real.sqrt 2 * (n : ℝ) - (m : ℝ)) : ℝ) : ℂ) * Complex.I) := by
      have hsum : 2 * (Real.pi : ℂ) * Complex.I * ((Real.sqrt 2 * (n : ℝ) : ℝ) : ℂ) =
          ((2 * Real.pi * (Real.sqrt 2 * (n : ℝ) - (m : ℝ)) : ℝ) : ℂ) * Complex.I +
          (m : ℂ) * (2 * (Real.pi : ℂ) * Complex.I) := by
        push_cast; ring
      rw [hsum, Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]
    have hrange : 2 * Real.pi * (Real.sqrt 2 * (n : ℝ) - (m : ℝ)) ∈ Ioc (-Real.pi) Real.pi := by
      have hpi : 0 < Real.pi := Real.pi_pos
      constructor <;> nlinarith [(abs_lt.1 hm_lt_quarter).1, (abs_lt.1 hm_lt_quarter).2]
    dsimp only [ψ, windingMap, toReal_ofReal]
    rw [h1, Complex.arg_one, mul_zero, sub_zero, h2, Complex.arg_exp_mul_I]
    exact (toIocMod_eq_self _).2 (by simpa [two_mul] using hrange)
  rw [hψ0, hψn] at hψ_eq
  have hzero : Real.sqrt 2 * (n : ℝ) - (m : ℝ) = 0 := by
    have hpi : (2 * Real.pi : ℝ) ≠ 0 := by positivity
    exact (mul_eq_zero.1 hψ_eq).resolve_left hpi
  have hrat : Real.sqrt 2 = ((m : ℚ) / (n : ℚ) : ℚ) := by
    push_cast
    have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hn_pos.ne'
    field_simp [hn0]
    linarith
  exact irrational_sqrt_two ⟨(m : ℚ) / (n : ℚ), hrat.symm⟩

/-- `IrrationalWindingLine` is not locally path-connected. -/
theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace IrrationalWindingLine :=
  fun _ ↦ not_locallyConnectedSpace inferInstance

/-- `IrrationalWindingLine` is not locally arc-connected. -/
theorem not_locallyInjectivelyPathConnectedSpace :
    ¬ LocallyInjectivelyPathConnectedSpace IrrationalWindingLine :=
  fun _ ↦ not_locallyPathConnectedSpace inferInstance

end IrrationalWindingLine

end TopologyByExample
