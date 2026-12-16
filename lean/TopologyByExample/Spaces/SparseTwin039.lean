/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.SparseTwin039`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.IrrationalWinding
section _Consolidated_001

/-!
# The irrational winding line

Give `ℝ` the topology induced by `t ↦ (t, √2 t)` into the torus `AddCircle 1 × AddCircle 1`.

* The map is an additive homomorphism, so translations are homeomorphisms and the space is
  homogeneous. The topology is coarser than the usual one, so straight segments are injective
  paths and the space is arc connected.
* Near `0` let `ℓ` lift a point of the circle to `[-1/2, 1/2)`, continuous away from `-1/2`. On
  the neighbourhood `U` of `0` where both coordinates lift into `(-1/4, 1/4)`, the continuous map
  `ℓ (√2 t) - √2 ℓ t` takes values in the countable set `√2 ℤ - ℤ`, so it vanishes on any
  connected neighbourhood `V ⊆ U` of `0`, which forces `V ⊆ (-1/4, 1/4)`. But irrational
  rotation is dense, so `V` contains a nonzero integer. Hence the space is not locally connected.

The declarations are in the namespace `TopologyByExample.IrrationalWinding`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.IrrationalWinding

local instance : Fact ((0 : ℝ) < 1) := ⟨one_pos⟩

/-- The circle `ℝ / ℤ`. -/
abbrev Circ : Type := AddCircle (1 : ℝ)

/-- The winding map into the torus. -/
def F (t : ℝ) : Circ × Circ := ((t : Circ), ((√2 * t : ℝ) : Circ))

theorem continuous_F : Continuous F :=
  (AddCircle.continuous_mk' 1).prodMk
    ((AddCircle.continuous_mk' 1).comp (continuous_const.mul continuous_id))

theorem F_add (s t : ℝ) : F (s + t) = F s + F t := by
  simp [F, mul_add]

/-- The real line with the topology induced by the winding map. -/
def Wind : Type := ℝ

/-- The identity from `ℝ`. -/
def ofR : ℝ → Wind := id

/-- The identity to `ℝ`. -/
def toR : Wind → ℝ := id

instance : TopologicalSpace Wind := TopologicalSpace.induced (F ∘ toR) inferInstance

theorem continuous_F_toR : Continuous (F ∘ toR) := continuous_induced_dom

theorem continuous_ofR : Continuous ofR := continuous_induced_rng.2 continuous_F

/-- Translation by `s`. -/
def translate (s : ℝ) : Wind ≃ₜ Wind where
  toFun t := ofR (toR t + s)
  invFun t := ofR (toR t - s)
  left_inv t := add_sub_cancel_right (toR t) s
  right_inv t := sub_add_cancel (toR t) s
  continuous_toFun := continuous_induced_rng.2 <| by
    have : ((F ∘ toR) ∘ fun t ↦ ofR (toR t + s)) = fun t ↦ (F ∘ toR) t + F s :=
      funext fun t ↦ F_add _ _
    rw [this]
    exact continuous_F_toR.add continuous_const
  continuous_invFun := continuous_induced_rng.2 <| by
    have : ((F ∘ toR) ∘ fun t ↦ ofR (toR t - s)) = fun t ↦ (F ∘ toR) t + F (-s) :=
      funext fun t ↦ F_add _ _
    rw [this]
    exact continuous_F_toR.add continuous_const

instance : HomogeneousSpace Wind :=
  ⟨fun x y ↦ ⟨translate (toR y - toR x), by
    change toR x + (toR y - toR x) = toR y
    ring⟩⟩

instance : InjectivelyPathConnectedSpace Wind := by
  refine ⟨fun x y hxy ↦ ?_⟩
  refine ⟨⟨⟨fun t ↦ ofR (toR x + (t : ℝ) * (toR y - toR x)),
    continuous_ofR.comp (by fun_prop)⟩, ?_, ?_⟩, ?_⟩
  · change toR x + ((0 : unitInterval) : ℝ) * (toR y - toR x) = toR x
    rw [Set.Icc.coe_zero, zero_mul, add_zero]
  · change toR x + ((1 : unitInterval) : ℝ) * (toR y - toR x) = toR y
    rw [Set.Icc.coe_one, one_mul, add_sub_cancel]
  intro s t hst
  have hd : toR y - toR x ≠ 0 := sub_ne_zero.2 fun h ↦ hxy h.symm
  have h1 : toR x + (s : ℝ) * (toR y - toR x) = toR x + t * (toR y - toR x) := hst
  exact Subtype.ext (mul_right_cancel₀ hd (add_left_cancel h1))

/-- The lift of the circle to `[-1/2, 1/2)`. -/
def ℓ (a : Circ) : ℝ := (AddCircle.equivIco 1 (-(1 / 2)) a : ℝ)

theorem continuousOn_ℓ : ContinuousOn ℓ {((-(1 / 2) : ℝ) : Circ)}ᶜ := fun _ hx ↦
  (continuous_subtypeVal.continuousAt.comp
    (AddCircle.continuousAt_equivIco 1 (-(1 / 2)) hx)).continuousWithinAt

theorem coe_ℓ (a : Circ) : ((ℓ a : ℝ) : Circ) = a := AddCircle.coe_equivIco

theorem ℓ_coe {x : ℝ} (hx : x ∈ Ico (-(1 / 2)) (1 / 2)) : ℓ x = x := by
  have hx' : x ∈ Ico (-(1 / 2)) (-(1 / 2) + 1) := by
    constructor <;> linarith [hx.1, hx.2]
  simp [ℓ, AddCircle.equivIco_coe_eq hx']

theorem ℓ_zero : ℓ 0 = 0 := by
  have := ℓ_coe (x := 0) ⟨by norm_num, by norm_num⟩
  simpa using this

theorem exists_int_of_coe_eq {x y : ℝ} (h : (x : Circ) = y) : ∃ n : ℤ, x - y = n := by
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (p := (1 : ℝ)) (x := x - y)).1
    (by rw [AddCircle.coe_sub, h, sub_self])
  exact ⟨n, by rw [← hn]; simp⟩

theorem ℓ_coe_sub (x : ℝ) : ∃ n : ℤ, ℓ x = x - n := by
  obtain ⟨n, hn⟩ := exists_int_of_coe_eq (coe_ℓ (x : Circ)).symm
  exact ⟨n, by linarith⟩

/-- The open set of the circle where the lift lies in `(-1/4, 1/4)`. -/
def O : Set Circ := {((-(1 / 2) : ℝ) : Circ)}ᶜ ∩ ℓ ⁻¹' Ioo (-(1 / 4)) (1 / 4)

theorem isOpen_O : IsOpen O :=
  continuousOn_ℓ.isOpen_inter_preimage isOpen_compl_singleton isOpen_Ioo

/-- The neighbourhood of `0` in the winding line. -/
def U : Set Wind := (F ∘ toR) ⁻¹' (O ×ˢ O)

theorem zero_mem_O : (0 : Circ) ∈ O := by
  refine ⟨fun h ↦ ?_, by simp [ℓ_zero]⟩
  have := congrArg ℓ h
  rw [ℓ_zero, ℓ_coe ⟨le_rfl, by norm_num⟩] at this
  norm_num at this

/-- A preconnected countable set of reals containing `a` is `{a}`. -/
theorem eq_of_isPreconnected_countable {s : Set ℝ} (hs : IsPreconnected s) (hc : s.Countable)
    {a b : ℝ} (ha : a ∈ s) (hb : b ∈ s) : b = a := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have := (hc.mono (hs.Icc_subset hb ha))
    have h' := Cardinal.mk_Icc_real h
    rw [← Cardinal.le_aleph0_iff_set_countable] at this
    exact absurd (h' ▸ this) (not_le.2 Cardinal.aleph0_lt_continuum)
  · have := (hc.mono (hs.Icc_subset ha hb))
    have h' := Cardinal.mk_Icc_real h
    rw [← Cardinal.le_aleph0_iff_set_countable] at this
    exact absurd (h' ▸ this) (not_le.2 Cardinal.aleph0_lt_continuum)

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Wind := by
  intro hlc
  have hU : IsOpen U := (isOpen_O.prod isOpen_O).preimage continuous_F_toR
  have h0 : ofR 0 ∈ U := by
    change ((0 : ℝ) : Circ) ∈ O ∧ ((√2 * 0 : ℝ) : Circ) ∈ O
    simpa using zero_mem_O
  obtain ⟨V, ⟨hVo, h0V, hVc⟩, hVU⟩ :=
    (LocallyConnectedSpace.open_connected_basis (ofR 0)).mem_iff.1 (hU.mem_nhds h0)
  let g : Wind → ℝ := fun t ↦ ℓ ((√2 * toR t : ℝ) : Circ) - √2 * ℓ (toR t : Circ)
  have hg : ContinuousOn g U := by
    have h1 : ContinuousOn (fun t : Wind ↦ ℓ (toR t : Circ)) U :=
      continuousOn_ℓ.comp (continuous_fst.comp continuous_F_toR).continuousOn
        fun t ht ↦ ht.1.1
    have h2 : ContinuousOn (fun t : Wind ↦ ℓ ((√2 * toR t : ℝ) : Circ)) U :=
      continuousOn_ℓ.comp (continuous_snd.comp continuous_F_toR).continuousOn
        fun t ht ↦ ht.2.1
    exact h2.sub (continuousOn_const.mul h1)
  have hrange : g '' V ⊆ range fun p : ℤ × ℤ ↦ √2 * p.1 - p.2 := by
    rintro _ ⟨t, -, rfl⟩
    obtain ⟨k, hk⟩ := ℓ_coe_sub (toR t)
    obtain ⟨m, hm⟩ := ℓ_coe_sub (√2 * toR t)
    exact ⟨(k, m), by simp only [g, hk, hm]; ring⟩
  have hzero : ∀ t ∈ V, g t = 0 := fun t ht ↦ by
    have := eq_of_isPreconnected_countable (hVc.isPreconnected.image g (hg.mono hVU))
      ((countable_range _).mono hrange) (mem_image_of_mem g h0V) (mem_image_of_mem g ht)
    simpa [g, ofR, toR, ℓ_zero] using this
  -- points of `V` lie in `(-1/4, 1/4)`
  have hsmall : ∀ t ∈ V, ℓ (toR t : Circ) = toR t := fun t ht ↦ by
    obtain ⟨k, hk⟩ := ℓ_coe_sub (toR t)
    obtain ⟨m, hm⟩ := ℓ_coe_sub (√2 * toR t)
    have h := hzero t ht
    simp only [g, hk, hm] at h
    have hk0 : k = 0 := by
      by_contra hk0
      refine irrational_sqrt_two.ne_rational m k ?_
      field_simp
      linarith
    simp [hk, hk0]
  -- density of irrational rotation
  obtain ⟨W, hW, hVW⟩ := isOpen_induced_iff.1 hVo
  let N : Set Circ := (fun a ↦ ((0 : Circ), a)) ⁻¹' W
  have hN : IsOpen N := hW.preimage (continuous_const.prodMk continuous_id)
  have h0N : (0 : Circ) ∈ N := by
    have : ofR 0 ∈ (F ∘ toR) ⁻¹' W := hVW ▸ h0V
    have hF0 : F 0 = ((0 : Circ), (0 : Circ)) := by simp [F]
    change F 0 ∈ W at this
    rwa [hF0] at this
  obtain ⟨x, hx, hx0⟩ : ∃ x : ℝ, (x : Circ) ∈ N ∧ (x : Circ) ≠ 0 := by
    have hpre : IsOpen (((↑) : ℝ → Circ) ⁻¹' N) := hN.preimage (AddCircle.continuous_mk' 1)
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hpre 0 (by simpa using h0N)
    refine ⟨min (δ / 2) (1 / 4), hball ?_, fun h ↦ ?_⟩
    · rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by positivity)]
      exact (min_le_left _ _).trans_lt (half_lt_self hδ)
    · have := congrArg ℓ h
      rw [ℓ_zero, ℓ_coe ⟨by linarith [(by positivity : 0 < min (δ / 2) (1 / 4))],
        (min_le_right _ _).trans_lt (by norm_num)⟩] at this
      exact (by positivity : (0 : ℝ) < min (δ / 2) (1 / 4)).ne' this
  have hd : DenseRange (· • ((√2 : ℝ) : Circ) : ℤ → Circ) :=
    AddCircle.denseRange_zsmul_coe_iff.2 (by simpa using irrational_sqrt_two)
  obtain ⟨k, hk⟩ := hd.exists_mem_open (hN.inter isOpen_compl_singleton) ⟨x, hx, hx0⟩
  have hkV : ofR (k : ℝ) ∈ V := by
    rw [← hVW]
    change F k ∈ W
    have h1 : ((k : ℝ) : Circ) = 0 :=
      (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨k, by simp⟩
    have h2 : ((√2 * k : ℝ) : Circ) = k • ((√2 : ℝ) : Circ) := by
      rw [← AddCircle.coe_zsmul, zsmul_eq_mul, mul_comm]
    have hF : F k = ((0 : Circ), k • ((√2 : ℝ) : Circ)) := by
      simp only [F, h1, h2]
    rw [hF]
    exact hk.1
  have := hsmall _ hkV
  have hk0 : (k : ℝ) = 0 := by
    have h1 : ((k : ℝ) : Circ) = 0 :=
      (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨k, by simp⟩
    change ℓ ((k : ℝ) : Circ) = k at this
    rw [h1, ℓ_zero] at this
    exact this.symm
  refine hk.2 ?_
  have : k = 0 := by exact_mod_cast hk0
  simp [this]

theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace Wind
    := fun _ ↦
  not_locallyConnectedSpace inferInstance

end TopologyByExample.IrrationalWinding

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.IrrationalWindingLine
section _Consolidated_002

/-!
# The irrational winding line on the 2-torus

`TopologyByExample.IrrationalWindingLine` is `ℝ` equipped with the topology induced by the
injective homomorphism
`φ : ℝ → ℂ × ℂ`, `t ↦ (exp (2π i t), exp (2π i √2 t))`.

## Main results

* `TopologyByExample.IrrationalWindingLine.admitsTopologicalGroupStructure`
* `TopologyByExample.IrrationalWindingLine.homogeneousSpace`
* `TopologyByExample.IrrationalWindingLine.arcConnectedSpace`
* `TopologyByExample.IrrationalWindingLine.not_locallyConnectedSpace`
* `TopologyByExample.IrrationalWindingLine.not_locallyPathConnectedSpace`
* `TopologyByExample.IrrationalWindingLine.not_locallyArcConnectedSpace`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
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

/-- `IrrationalWindingLine` is homogeneous (every topological group is homogeneous). -/
theorem homogeneousSpace : HomogeneousSpace IrrationalWindingLine where
  out x y := ⟨Homeomorph.addRight (y - x), by simp⟩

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

private theorem windingMap_injective : Function.Injective windingMap := by
  intro x y hxy
  have h1 : Complex.arg (windingMap x).1 = Complex.arg (windingMap y).1 :=
    congrArg (fun p : ℂ × ℂ ↦ Complex.arg p.1) hxy
  have h2 : Complex.arg (windingMap x).2 = Complex.arg (windingMap y).2 :=
    congrArg (fun p : ℂ × ℂ ↦ Complex.arg p.2) hxy
  obtain ⟨k₁, hk₁⟩ := arg_exp_mul_I_sub x.toReal
  obtain ⟨k₂, hk₂⟩ := arg_exp_mul_I_sub y.toReal
  obtain ⟨l₁, hl₁⟩ := arg_exp_mul_I_sub (Real.sqrt 2 * x.toReal)
  obtain ⟨l₂, hl₂⟩ := arg_exp_mul_I_sub (Real.sqrt 2 * y.toReal)
  dsimp only [windingMap] at h1 h2
  rw [hk₁, hk₂] at h1
  rw [hl₁, hl₂] at h2
  have htwo_pi : (2 * Real.pi : ℝ) ≠ 0 := by positivity
  have hmr : x.toReal - y.toReal = ((k₁ - k₂ : ℤ) : ℝ) := by
    have := mul_left_cancel₀ htwo_pi h1
    push_cast; linarith
  have hnr : Real.sqrt 2 * (x.toReal - y.toReal) = ((l₁ - l₂ : ℤ) : ℝ) := by
    have := mul_left_cancel₀ htwo_pi h2
    push_cast; linarith
  have hm0 : k₁ - k₂ = 0 := by
    by_contra hm_ne
    have hq : ((((l₁ - l₂ : ℤ) : ℚ) / ((k₁ - k₂ : ℤ) : ℚ) : ℚ) : ℝ) = Real.sqrt 2 := by
      have hm_r : ((k₁ - k₂ : ℤ) : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hm_ne
      rw [hmr] at hnr
      push_cast
      rw [div_eq_iff (by exact_mod_cast hm_r)]
      push_cast at hnr
      linarith
    exact irrational_sqrt_two ⟨((l₁ - l₂ : ℤ) : ℚ) / ((k₁ - k₂ : ℤ) : ℚ), hq⟩
  rw [hm0, Int.cast_zero] at hmr
  change x.toReal = y.toReal
  linarith

/-- `IrrationalWindingLine` is arc connected: linear segments in `ℝ` give embedded arcs
in `IrrationalWindingLine`. -/
theorem arcConnectedSpace : ArcConnectedSpace IrrationalWindingLine where
  exists_arc x y hxy := by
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
    have hfinj : Function.Injective f := by
      intro s t hst
      apply Subtype.ext
      have h1 : ((s : ℝ) - (t : ℝ)) * (y' - x') = 0 := by
        have : (1 - (s : ℝ)) * x' + (s : ℝ) * y' =
            (1 - (t : ℝ)) * x' + (t : ℝ) * y' := hst
        linarith
      rcases mul_eq_zero.1 h1 with hst' | hyx
      · linarith
      · exact (hxy (by change x' = y'; linarith)).elim
    have : T2Space IrrationalWindingLine :=
      (Topology.IsEmbedding.mk ⟨rfl⟩ windingMap_injective).t2Space
    exact ⟨⟨⟨f, hf⟩, by change (1 - (0 : ℝ)) * x' + (0 : ℝ) * y' = x'; ring,
      by change (1 - (1 : ℝ)) * x' + (1 : ℝ) * y' = y'; ring⟩,
      (hf.isClosedEmbedding hfinj).isEmbedding⟩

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
theorem not_locallyArcConnectedSpace : ¬ LocallyArcConnectedSpace IrrationalWindingLine :=
  fun _ ↦ not_locallyPathConnectedSpace inferInstance

end IrrationalWindingLine

end TopologyByExample

end
end _Consolidated_002
