/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
public import Mathlib.Analysis.CStarAlgebra.GelfandDuality
public import Mathlib.Analysis.Complex.UpperHalfPlane.ProperAction
public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.MeasureTheory.Function.LpSpace.ContinuousCompMeasurePreserving
public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.Topology.Algebra.PontryaginDual
public import Mathlib.Topology.LocallyConstant.Basic
import TopologyByExample.Theorems.SparseTwin012
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0322`

Consolidated from 12 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0322/Components.lean
section _Consolidated_001

/-!
# Small subgroups modulo the identity component

We prove the part of van Dantzig's theorem we need by translating a compact open neighborhood
and taking its stabilizer. In a locally compact group we apply this to the group of components.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

variable {M : Type*} [Group M] [TopologicalSpace M] [IsTopologicalGroup M]

/-- The identity component is invariant under conjugation. -/
theorem normal_component : (Subgroup.connectedComponentOfOne M).Normal where
  conj_mem x hx m := by
    have hc : Continuous (fun y : M => m * y * m⁻¹) := by fun_prop
    have h := hc.mapsTo_connectedComponent 1 hx
    change m * x * m⁻¹ ∈ connectedComponent (1 : M)
    simpa only [mul_one, mul_inv_cancel] using h

/-- A locally compact totally disconnected Hausdorff group has a basis of open subgroups at
the identity, in the sense that every neighborhood of the identity contains one. -/
theorem exists_open_subgroup [LocallyCompactSpace M] [T2Space M]
    [TotallyDisconnectedSpace M] {U : Set M} (hU : U ∈ 𝓝 (1 : M)) :
    ∃ P : Subgroup M, (P : Set M) ∈ 𝓝 (1 : M) ∧ (P : Set M) ⊆ U := by
  obtain ⟨V, hVU, hVo, hV⟩ := mem_nhds_iff.mp hU
  obtain ⟨K, hK, hi, hKV⟩ := exists_compact_subset hVo hV
  obtain ⟨W, hW, h1, hWK⟩ := exists_isClopen_mem_of_isOpen isOpen_interior hi
  have hWc := hK.of_isClosed_subset hW.1 (hWK.trans interior_subset)
  obtain ⟨S, T, hS, -, h1S, hWT, hst⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (1 : M))) hWc (hW.2.preimage continuous_mul)
    (by rintro ⟨x, y⟩ ⟨hx, hy⟩; simpa only [show x = 1 from hx, mem_preimage, one_mul] using hy)
  have hsub : ∀ m ∈ S, m • W ⊆ W :=
    fun m hm => smul_set_subset_iff.mpr fun y hy => hst (mk_mem_prod hm (hWT hy))
  refine ⟨MulAction.stabilizer M W, ?_, ?_⟩
  · have hS1 := hS.mem_nhds (h1S (mem_singleton 1))
    filter_upwards [hS1, inv_mem_nhds_one M hS1] with m hm hmi
    refine MulAction.mem_stabilizer_iff.mpr (Subset.antisymm (hsub m hm) ?_)
    simpa only [inv_inv] using smul_set_subset_iff_subset_inv_smul_set.mp (hsub m⁻¹ hmi)
  · intro m hm
    have hw : m • W = W := MulAction.mem_stabilizer_iff.mp hm
    apply hVU (hKV (interior_subset (hWK _)))
    rw [← hw]
    simpa only [smul_eq_mul, mul_one] using smul_mem_smul_set (a := m) h1

private theorem components_totallyDisconnected
    [(Subgroup.connectedComponentOfOne M).Normal] :
    TotallyDisconnectedSpace (M ⧸ Subgroup.connectedComponentOfOne M) := by
  let H := Subgroup.connectedComponentOfOne M
  have hf : ∀ q : M ⧸ H, IsConnected (QuotientGroup.mk ⁻¹' {q}) := by
    intro q
    obtain ⟨x, rfl⟩ := QuotientGroup.mk'_surjective H q
    have he : QuotientGroup.mk ⁻¹' {(QuotientGroup.mk' H) x} = x • connectedComponent (1 : M) := by
      ext y
      rw [mem_preimage, mem_singleton_iff, eq_comm, QuotientGroup.mk'_apply, QuotientGroup.eq,
        mem_smul_set_iff_inv_smul_mem]
      rfl
    rw [he, smul_connectedComponent]
    exact isConnected_connectedComponent
  rw [totallyDisconnectedSpace_iff_connectedComponent_one]
  change connectedComponent (QuotientGroup.mk (1 : M) : M ⧸ H) = {1}
  rw [← (QuotientGroup.isQuotientMap_mk H).image_connectedComponent hf]
  exact Subset.antisymm (image_subset_iff.mpr fun x hx =>
    (QuotientGroup.eq_one_iff x).mpr hx) (singleton_subset_iff.mpr
      ⟨1, mem_connectedComponent, map_one (QuotientGroup.mk' H)⟩)

/-- Each identity neighborhood contains representatives modulo the identity component of
every element of some open subgroup. -/
theorem exists_subgroup_mod_component [LocallyCompactSpace M]
    {U : Set M} (hU : U ∈ 𝓝 (1 : M)) :
    ∃ P : Subgroup M, (P : Set M) ∈ 𝓝 (1 : M) ∧
      ∀ m ∈ P, ∃ u ∈ U, u⁻¹ * m ∈ connectedComponent (1 : M) := by
  let H := Subgroup.connectedComponentOfOne M
  have : H.Normal := normal_component
  have : IsClosed (H : Set M) := isClosed_connectedComponent
  have : TotallyDisconnectedSpace (M ⧸ H) := components_totallyDisconnected
  let q := QuotientGroup.mk' H
  have hq : q '' U ∈ 𝓝 (1 : M ⧸ H) := by
    rw [← map_one q]
    exact QuotientGroup.isOpenMap_coe.image_mem_nhds hU
  obtain ⟨P, hP, hPU⟩ := exists_open_subgroup hq
  refine ⟨P.comap q, ?_, fun m hm => ?_⟩
  · have hq' : Continuous q := QuotientGroup.continuous_mk
    exact hq'.continuousAt.preimage_mem_nhds (by rw [map_one q]; exact hP)
  · obtain ⟨u, hu, he⟩ := hPU hm
    exact ⟨u, hu, QuotientGroup.eq.mp he⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_001

-- Source: TbeOp0322/Cover/Basic.lean
section _Consolidated_002

/-!
# The lifted angle of the automorphy factor

For a real matrix of determinant one, the bottom row gives a nowhere vanishing
affine function on the upper half-plane. Its ratio to the value at the imaginary
unit misses the negative real axis. A real lift at that base point therefore
extends uniquely, and the extensions obey the product identity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Matrix Complex Set Topology
open scoped MatrixGroups UpperHalfPlane Real

/-- The automorphy factor on the upper half-plane. -/
def factor (g : SL(2, ℝ)) (z : ℍ) := UpperHalfPlane.denom g z

theorem factor_ne (g : SL(2, ℝ)) (z : ℍ) : factor g z ≠ 0 :=
  UpperHalfPlane.denom_ne_zero g z

theorem factor_mul (g h : SL(2, ℝ)) (z : ℍ) :
    factor (g * h) z = factor g (h • z) * factor h z := by
  unfold factor
  rw [UpperHalfPlane.coe_specialLinearGroup_apply]
  rw [map_mul]
  exact UpperHalfPlane.denom_cocycle g h z.im_ne_zero

@[simp] theorem factor_one (z : ℍ) : factor 1 z = 1 := by
  change UpperHalfPlane.denom 1 z = 1
  simp only [UpperHalfPlane.denom_one]

theorem continuous_factor :
    Continuous (fun p : SL(2, ℝ) × ℍ ↦ factor p.1 p.2) := by
  change Continuous fun p : SL(2, ℝ) × ℍ ↦
    (p.1 1 0 : ℂ) * (p.2 : ℂ) + (p.1 1 1 : ℂ)
  fun_prop

local notation "ι" => UpperHalfPlane.I

/-- The quotient always lies in the domain of the continuous principal argument. -/
theorem factor_slit (g : SL(2, ℝ)) (z : ℍ) : factor g z / factor g ι ∈ slitPlane := by
  by_cases hc : g 1 0 = 0
  · have he : factor g z = factor g ι := by
      change (g 1 0 : ℂ) * z + (g 1 1 : ℂ) = (g 1 0 : ℂ) * (ι : ℂ) + (g 1 1 : ℂ)
      simp only [Fin.isValue, hc, ofReal_zero, zero_mul, zero_add, UpperHalfPlane.coe_I]
    rw [he, div_self (factor_ne g _)]
    simp only [one_mem_slitPlane]
  let w := factor g z / factor g ι
  have he : w * factor g ι = factor g z := div_mul_cancel₀ _ (factor_ne _ _)
  apply mem_slitPlane_iff.mpr
  change 0 < w.re ∨ w.im ≠ 0
  by_cases hi : w.im = 0
  · left
    have h := congrArg Complex.im he
    have hm (t : ℍ) : (factor g t).im = g 1 0 * t.im := by
      change ((g 1 0 : ℂ) * (t : ℂ) + (g 1 1 : ℂ)).im = _
      simp only [Fin.isValue, add_im, mul_im, ofReal_re, UpperHalfPlane.coe_im, ofReal_im,
          UpperHalfPlane.coe_re, zero_mul, add_zero]
    rw [mul_im, hm, hm, hi, zero_mul, add_zero, show UpperHalfPlane.I.im = 1 by simp] at h
    rw [mul_one, mul_comm] at h
    exact (mul_left_cancel₀ hc h).symm ▸ z.im_pos
  · exact Or.inr hi

theorem equal_lifts {X : Type} [TopologicalSpace X] [PreconnectedSpace X]
    {f g : X → ℝ} (hf : Continuous f) (hg : Continuous g)
    (he : ∀ x, (f x : Real.Angle) = (g x : Real.Angle))
    (x : X) (hx : f x = g x) (y : X) : f y = g y := by
  have hd : IsDiscrete (AddSubgroup.zmultiples (2 * π) : Set ℝ) :=
    isDiscrete_iff_discreteTopology.mpr (NormedSpace.discreteTopology_zmultiples _)
  have h := isPreconnected_univ.constant_of_mapsTo hd (hf.sub hg).continuousOn
    (fun z _ ↦ AddSubgroup.mem_zmultiples_iff.mpr
      (Real.Angle.coe_eq_zero_iff.mp (by rw [Pi.sub_apply, Real.Angle.coe_sub, he, sub_self])))
    (mem_univ y) (mem_univ x)
  exact sub_eq_zero.mp (h.trans (sub_eq_zero.mpr hx))

/-- A real angle above the value of the automorphy factor at the imaginary unit. -/
def Cover := {p : SL(2, ℝ) × ℝ // (p.2 : Real.Angle) = ((factor p.1 ι).arg : Real.Angle)}

namespace Cover

instance : TopologicalSpace Cover := inferInstanceAs (TopologicalSpace (Subtype _))
instance : T2Space Cover := inferInstanceAs (T2Space (Subtype _))

instance : LocallyCompactSpace Cover := by
  let _ : LocallyCompactSpace (Matrix (Fin 2) (Fin 2) ℝ) :=
    inferInstanceAs (LocallyCompactSpace (Fin 2 → Fin 2 → ℝ))
  have : LocallyCompactSpace SL(2, ℝ) :=
    SpecialLinearGroup.isClosedEmbedding_val.locallyCompactSpace
  apply IsClosed.locallyCompactSpace (s := {p : SL(2, ℝ) × ℝ |
    (p.2 : Real.Angle) = ((factor p.1 ι).arg : Real.Angle)})
  refine isClosed_eq (Real.Angle.continuous_coe.comp continuous_snd) ?_
  have hh : Continuous fun p : SL(2, ℝ) × ℝ ↦ factor p.1 ι :=
    continuous_factor.comp (continuous_fst.prodMk continuous_const)
  exact continuous_iff_continuousAt.mpr fun p ↦
    (continuousAt_arg_coe_angle (factor_ne p.1 ι)).comp
      (f := fun q : SL(2, ℝ) × ℝ ↦ factor q.1 ι) hh.continuousAt

/-- Projection to the matrix component. -/
def base (g : Cover) : SL(2, ℝ) := g.val.1
/-- Real angle over the imaginary unit. -/
def angle (g : Cover) : ℝ := g.val.2
/-- The continuous lift of the argument on the whole upper half-plane. -/
def lift (g : Cover) (z : ℍ) : ℝ := g.angle + (factor g.base z / factor g.base ι).arg

theorem base_angle (g : Cover) :
    (g.angle : Real.Angle) = ((factor g.base ι).arg : Real.Angle) := g.property

theorem lift_angle (g : Cover) (z : ℍ) :
    (g.lift z : Real.Angle) = ((factor g.base z).arg : Real.Angle) := by
  rw [lift, Real.Angle.coe_add, base_angle, arg_div_coe_angle (factor_ne _ _) (factor_ne _ _)]
  abel

theorem continuous_base : Continuous base :=
  continuous_fst.comp (continuous_subtypeVal (p := fun p : SL(2, ℝ) × ℝ ↦
    (p.2 : Real.Angle) = ((factor p.1 ι).arg : Real.Angle)))

theorem continuous_angle : Continuous angle :=
  continuous_snd.comp (continuous_subtypeVal (p := fun p : SL(2, ℝ) × ℝ ↦
    (p.2 : Real.Angle) = ((factor p.1 ι).arg : Real.Angle)))

theorem continuous_lift {X : Type} [TopologicalSpace X] {g : X → Cover} {z : X → ℍ}
    (hg : Continuous g) (hz : Continuous z) :
    Continuous fun x ↦ (g x).lift (z x) := by
  have hb := continuous_base.comp hg
  refine (continuous_angle.comp hg).add (continuousOn_arg.comp_continuous ?_ ?_)
  · exact (continuous_factor.comp (hb.prodMk hz)).div
      (continuous_factor.comp (hb.prodMk continuous_const)) (fun _ ↦ factor_ne _ _)
  · exact fun _ ↦ factor_slit _ _

@[simp] theorem lift_I (g : Cover) : g.lift ι = g.angle := by
  simp only [lift, div_self (factor_ne _ _), arg_one, add_zero]

@[ext] theorem ext {g h : Cover} (hb : g.base = h.base) (ha : g.angle = h.angle) :
    g = h := Subtype.ext (Prod.ext hb ha)

instance : One Cover := ⟨⟨(1, 0), by simp⟩⟩

instance : Mul Cover where
  mul g h := ⟨(g.base * h.base, g.lift (h.base • ι) + h.angle), by
    dsimp only
    rw [Real.Angle.coe_add, lift_angle, base_angle, factor_mul,
      arg_mul_coe_angle (factor_ne _ _) (factor_ne _ _)]⟩

@[simp] theorem base_mul (g h : Cover) : (g * h).base = g.base * h.base := rfl
@[simp] theorem angle_mul (g h : Cover) :
    (g * h).angle = g.lift (h.base • ι) + h.angle := rfl
@[simp] theorem base_one : (1 : Cover).base = 1 := rfl
@[simp] theorem angle_one : (1 : Cover).angle = 0 := rfl
@[simp] theorem lift_one (z : ℍ) : (1 : Cover).lift z = 0 := by simp [lift]

theorem lift_mul (g h : Cover) (z : ℍ) :
    (g * h).lift z = g.lift (h.base • z) + h.lift z := by
  refine equal_lifts (f := (g * h).lift) (g := fun w ↦ g.lift (h.base • w) + h.lift w)
    (continuous_lift continuous_const continuous_id)
    ((continuous_lift continuous_const (continuous_const.smul continuous_id)).add
      (continuous_lift continuous_const continuous_id)) ?_ ι (by simp) z
  intro w
  rw [Real.Angle.coe_add, lift_angle, lift_angle, lift_angle, base_mul, factor_mul,
    arg_mul_coe_angle (factor_ne _ _) (factor_ne _ _)]

instance : Inv Cover where
  inv g := ⟨(g.base⁻¹, -g.lift (g.base⁻¹ • ι)), by
    dsimp only
    have h := factor_mul g.base g.base⁻¹ ι
    rw [mul_inv_cancel, factor_one] at h
    have e := congrArg (fun z : ℂ ↦ (z.arg : Real.Angle)) h
    simp only [arg_one, Real.Angle.coe_zero, arg_mul_coe_angle (factor_ne _ _) (factor_ne _ _)] at e
    rw [Real.Angle.coe_neg, lift_angle, eq_comm, eq_neg_iff_add_eq_zero, add_comm]
    exact e.symm⟩

@[simp] theorem base_inv (g : Cover) : (g⁻¹).base = g.base⁻¹ := rfl
@[simp] theorem angle_inv (g : Cover) : (g⁻¹).angle = -g.lift (g.base⁻¹ • ι) := rfl

instance : Group Cover where
  mul_assoc g h k := by ext <;> simp [lift_mul, mul_smul, mul_assoc, add_assoc]
  one_mul g := by ext <;> simp
  mul_one g := by ext <;> simp
  inv_mul_cancel g := by
    have hh : g * g⁻¹ = 1 := by ext <;> simp
    have hl := lift_mul g g⁻¹ (g.base • ι)
    rw [hh, lift_one, base_inv, inv_smul_smul, lift_I] at hl
    exact ext (inv_mul_cancel _) ((add_comm _ _).trans hl.symm)

theorem continuous_pair {X : Type} [TopologicalSpace X] {g : X → Cover}
    (hb : Continuous fun x ↦ (g x).base) (ha : Continuous fun x ↦ (g x).angle) :
    Continuous g := (hb.prodMk ha).subtype_mk (fun x ↦ (g x).property)

instance : IsTopologicalGroup Cover where
  continuous_mul := by
    apply continuous_pair
    · exact (continuous_base.comp continuous_fst).mul (continuous_base.comp continuous_snd)
    · exact (continuous_lift continuous_fst
        ((continuous_base.comp continuous_snd).smul continuous_const)).add
          (continuous_angle.comp continuous_snd)
  continuous_inv := by
    apply continuous_pair
    · exact continuous_base.inv
    · exact (continuous_lift continuous_id
        (continuous_base.inv.smul continuous_const)).neg

end Cover

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_002

-- Source: TbeOp0322/Exponential.lean
section _Consolidated_003

/-!
# Continuous one-parameter groups in Banach algebras

A continuous one-parameter group in a real Banach algebra is differentiable. To see this
without a prior smoothness theorem, average on a short interval. The average is invertible
and the translates of the average are differentiable by the fundamental theorem of calculus.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open intervalIntegral NormedSpace

variable {D : Type*} [NormedRing D] [NormedAlgebra ℝ D] [CompleteSpace D]

private theorem has_generator (f : ℝ → D) (hc : Continuous f) (h₀ : f 0 = 1)
    (h : ∀ s t, f (s + t) = f s * f t) :
    ∃ B : D, ∀ t : ℝ, HasDerivAt f (f t * B) t := by
  let F := fun t : ℝ => ∫ x in (0 : ℝ)..t, f x
  have hd (t : ℝ) : HasDerivAt F (f t) t :=
    integral_hasDerivAt_right (hc.intervalIntegrable 0 t)
      (hc.stronglyMeasurableAtFilter _ _) hc.continuousAt
  have ht : Tendsto (fun a => a⁻¹ • F a) (𝓝[≠] (0 : ℝ)) (𝓝 1) := by
    simpa [F, h₀] using (hd 0).tendsto_slope_zero
  obtain ⟨a, ha⟩ := (ht.eventually (Units.isOpen.eventually_mem isUnit_one)).exists
  obtain ⟨u, hu⟩ : IsUnit (a⁻¹ • F a) := ha
  refine ⟨(a⁻¹ • (f a - 1)) * ↑u⁻¹, fun t => ?_⟩
  have he (s : ℝ) : a⁻¹ • (F (s + a) - F s) = f s * ↑u := by
    rw [hu, mul_smul_comm]
    congr 1
    unfold F
    rw [integral_interval_sub_left (hc.intervalIntegrable 0 (s + a))
      (hc.intervalIntegrable 0 s)]
    have hL : ∫ x in (0 : ℝ)..a, f s * f x = f s * ∫ x in (0 : ℝ)..a, f x :=
      (ContinuousLinearMap.mul ℝ D (f s)).intervalIntegral_comp_comm (hc.intervalIntegrable 0 a)
    rw [← hL]
    simp_rw [← h, integral_comp_add_left, add_zero]
  have hd' := (((hd (t + a)).comp_add_const t a).sub (hd t)).const_smul a⁻¹
  have hd'' : HasDerivAt (fun s => f s * ↑u) (f t * (a⁻¹ • (f a - 1))) t := by
    simp only [Pi.smul_def, Pi.sub_def, he, h, mul_smul_comm, mul_sub, mul_one] at hd' ⊢
    exact hd'
  simpa only [Algebra.smul_mul_assoc, Algebra.mul_smul_comm, mul_assoc, Units.mul_inv,
      mul_one] using hd''.mul_const (↑u⁻¹ : D)

/-- Every continuous one-parameter subgroup of a real Banach algebra is exponential. -/
theorem one_parameter_exp (f : ℝ → D) (hc : Continuous f) (h₀ : f 0 = 1)
    (h : ∀ s t, f (s + t) = f s * f t) :
    ∃ B : D, ∀ t : ℝ, f t = exp (t • B) := by
  obtain ⟨B, hd⟩ := has_generator f hc h₀ h
  let H := fun t : ℝ => f t * exp (t • (-B))
  have hH (t : ℝ) : HasDerivAt H 0 t := by
    have he := (hd t).mul (hasDerivAt_exp_smul_const' (-B) t)
    simpa [H, Pi.mul_def, mul_assoc] using he
  refine ⟨B, fun t => ?_⟩
  have he := is_const_of_deriv_eq_zero (fun t => (hH t).differentiableAt)
    (fun t => (hH t).deriv) t 0
  have hu : f t * exp (-(t • B)) = 1 := by simpa [H, h₀] using he
  let : NormedAlgebra ℚ D := NormedAlgebra.restrictScalars ℚ ℝ D
  have hi := congrArg (· * exp (t • B)) hu
  rwa [mul_assoc, ← exp_add_of_commute (Commute.refl _).neg_left, neg_add_cancel,
    exp_zero, mul_one, one_mul] at hi

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_003

-- Source: TbeOp0322/Roots.lean
section _Consolidated_004

/-!
# Two root subgroups of a covering group

We isolate the relations needed to detect an unbounded cyclic subgroup invisible in all
continuous linear representations. The intended example is the simply connected cover of
`SL₂(ℝ)` with the lifts of the two elementary unipotent subgroups.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

/-- The standard Weyl element associated to the two root subgroups at a real parameter. -/
noncomputable def weyl {G : Type*} [Group G] (x y : ℝ → G) (t : ℝ) := x t * y (-(t⁻¹)) * x t

/-- The positive-parameter Weyl relation together with a non-precompact fourth power. -/
structure RootPair (G : Type*) [Group G] [TopologicalSpace G] where
  /-- First root subgroup. -/
  x : ℝ → G
  /-- Opposite root subgroup. -/
  y : ℝ → G
  /-- Continuity on the first root subgroup. -/
  continuous_x : Continuous x
  /-- Continuity on the second root subgroup. -/
  continuous_y : Continuous y
  /-- The additive law for the first root subgroup. -/
  x_add : ∀ s t, x (s + t) = x s * x t
  /-- The additive law for the second root subgroup. -/
  y_add : ∀ s t, y (s + t) = y s * y t
  /-- Squaring a positive parameter in the lifted diagonal subgroup. -/
  weyl_mul : ∀ t : ℝ, 0 < t →
    weyl x y t * (weyl x y 1)⁻¹ * weyl x y t = weyl x y (t ^ 2)
  /-- The fourth power of the Weyl element generates a subgroup without compact closure. -/
  unbounded : ¬ IsCompact (closure (Subgroup.zpowers (weyl x y 1 ^ 4) : Set G))

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_004

-- Source: TbeOp0322/Spectrum.lean
section _Consolidated_005

/-!
# Detecting one group element via a commutative C⋆-algebra

A unitary representation of an abelian group need only be strongly continuous. To get a
continuous character by Gelfand duality we use a multiplier `T` whose translates vary in
operator norm. In the application `T` is an average over a compact neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped IsMulCommutative

variable {G D : Type*} [CommGroup G] [TopologicalSpace G] [CStarAlgebra D]

private theorem character_of_multiplier [IsMulCommutative D]
    (π : G →* D) (hπ : ∀ x, star (π x) = π x⁻¹)
    (T : D) (hc : Continuous fun x => π x * T)
    (g : G) (hg : π g * T ≠ T) :
    ∃ χ : ContinuousMonoidHom G Circle, χ g ≠ 1 := by
  let F := gelfandStarTransform D
  have hn : ∃ z, F (π g * T) z ≠ F T z := by
    by_contra! h
    exact hg (F.injective (ContinuousMap.ext h))
  obtain ⟨z, hz⟩ := hn
  rw [map_mul, ContinuousMap.mul_apply] at hz
  have ht : F T z ≠ 0 := fun h => hz (by rw [h, mul_zero])
  have hu (x : G) : ‖F (π x) z‖ = 1 := by
    have h : star (F (π x) z) * F (π x) z = 1 := by
      change (star (F (π x)) * F (π x)) z = 1
      rw [← map_star, ← map_mul, hπ, ← map_mul, inv_mul_cancel, map_one, map_one]
      rfl
    have h' := congrArg norm h
    rw [norm_mul, norm_star, norm_one] at h'
    nlinarith [norm_nonneg (F (π x) z)]
  have hcont : Continuous fun x => F (π x) z := by
    have he : (fun x => F (π x) z) = fun x => F (π x * T) z / F T z := by
      ext x : 1
      rw [map_mul, ContinuousMap.mul_apply, mul_div_cancel_right₀ _ ht]
    rw [he]
    have hF : Continuous F := (gelfandTransform_isometry D).continuous
    exact ((hF.comp hc).eval continuous_const).div_const _
  let χ : ContinuousMonoidHom G Circle :=
    { toFun := fun x => ⟨F (π x) z, by
          change F (π x) z ∈ Metric.sphere (0 : ℂ) 1
          simpa only [mem_sphere_iff_norm, sub_zero] using hu x⟩
      map_one' := Circle.ext (by change F (π 1) z = _; rw [map_one, map_one]; rfl)
      map_mul' := fun x y => Circle.ext (by
        change F (π (x * y)) z = _
        rw [map_mul, map_mul]
        rfl)
      continuous_toFun := continuous_induced_rng.mpr hcont }
  refine ⟨χ, fun he => hz ?_⟩
  have he' : F (π g) z = 1 := congrArg (fun t : Circle => (t : ℂ)) he
  rw [he', one_mul]

/-- A norm-continuous orbit in the double commutant of a unitary representation detects
a continuous circle-valued character. -/
theorem character_of_commutant (π : G →* D) (hπ : ∀ x, star (π x) = π x⁻¹)
    (T : D) (hT : ∀ u, (∀ x, π x * u = u * π x) → u * T = T * u)
    (hc : Continuous fun x => π x * T) (g : G) (hg : π g * T ≠ T) :
    ∃ χ : ContinuousMonoidHom G Circle, χ g ≠ 1 := by
  let C := StarSubalgebra.centralizer ℂ (range π)
  let B := StarSubalgebra.centralizer ℂ (C : Set D)
  have hC (x : G) : π x ∈ C := by
    apply (StarSubalgebra.mem_centralizer_iff ℂ).mpr
    rintro _ ⟨y, rfl⟩
    rw [hπ]
    exact ⟨(Commute.all y x).map π, (Commute.all y⁻¹ x).map π⟩
  have hfirst (u : D) (hu : u ∈ C) (x : G) : π x * u = u * π x :=
    ((StarSubalgebra.mem_centralizer_iff ℂ).mp hu _ ⟨x, rfl⟩).1
  have hB (x : G) : π x ∈ B := by
    apply (StarSubalgebra.mem_centralizer_iff ℂ).mpr
    exact fun u hu => ⟨(hfirst u hu x).symm, (hfirst _ (C.star_mem' hu) x).symm⟩
  have hs : B ≤ C := by
    intro x hx
    apply (StarSubalgebra.mem_centralizer_iff ℂ).mpr
    rintro _ ⟨y, rfl⟩
    exact (StarSubalgebra.mem_centralizer_iff ℂ).mp hx _ (hC y)
  have : IsClosed (B : Set D) := isClosed_centralizer _
  have : IsMulCommutative B := ⟨⟨fun x y => Subtype.ext
    (((StarSubalgebra.mem_centralizer_iff ℂ).mp y.property x.val (hs x.property)).1)⟩⟩
  have hmem : T ∈ B := by
    apply (StarSubalgebra.mem_centralizer_iff ℂ).mpr
    exact fun u hu => ⟨hT u (hfirst u hu), hT _ (hfirst _ (C.star_mem' hu))⟩
  exact character_of_multiplier (π.codRestrict B hB) (fun x => Subtype.ext (hπ x))
    ⟨T, hmem⟩ (continuous_induced_rng.mpr hc) g (fun h => hg (congrArg Subtype.val h))

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_005

-- Source: TbeOp0322/Orbit.lean
section _Consolidated_006

/-!
# Character orbits under locally compact groups

Suppose `M` acts continuously by automorphisms on a locally compact group `A` and the identity
component acts trivially. For a fixed character `χ` and element `x` the function `m ↦ χ (m • x)`
is locally constant. We prove a uniform statement on compact neighborhoods by using the
expansion of squaring near the identity in the circle. Compact generation is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

private noncomputable def size (z : Circle) : ℝ := ‖(z : ℂ) - 1‖

private theorem size_sq (z : Circle) (hz : size z < 1 / 4) :
    7 / 4 * size z ≤ size (z ^ 2) := by
  have h := norm_sub_norm_le (2 : ℂ) ((z : ℂ) + 1)
  rw [Complex.norm_two, show (2 : ℂ) - ((z : ℂ) + 1) = -((z : ℂ) - 1) by ring,
    norm_neg] at h
  unfold size at hz ⊢
  rw [Circle.coe_pow, show (z : ℂ) ^ 2 - 1 = ((z : ℂ) + 1) * ((z : ℂ) - 1) by ring,
    norm_mul]
  exact mul_le_mul_of_nonneg_right (by linarith) (norm_nonneg _)

private theorem size_le (z w : Circle) : size z ≤ size (w * z) + size w := by
  unfold size
  rw [Circle.coe_mul, ← one_mul ‖(z : ℂ) - 1‖, ← Circle.norm_coe w, ← norm_mul, mul_sub,
    mul_one, ← sub_sub_sub_cancel_right ((w : ℂ) * z) (w : ℂ) 1]
  exact norm_sub_le _ _

variable {M A : Type*} [Group M] [Group A] (α : M →* MulAut A)

private def diff (m : M) (x : A) := α m x / x

private theorem diff_sq (m : M) (x : A) :
    diff α (m ^ 2) x = diff α m (diff α m x) * diff α m x ^ 2 := by
  simp only [diff, sq, map_mul, MulAut.mul_apply, map_div]
  rw [← mul_assoc, div_mul_cancel, div_mul_div_cancel]

private theorem fixed (χ : A →* Circle) (P : Subgroup M) (F : Set A) (hF : 1 ∈ F)
    (h : ∀ m ∈ P, ∀ x ∈ F, size (χ (diff α m x)) < 1 / 4 ∧
      diff α m x ∈ F ∧ diff α m x ^ 2 ∈ F) :
    ∀ m ∈ P, ∀ x ∈ F, χ (α m x) = χ x := by
  let S := {d : ℝ | ∃ m ∈ P, ∃ x ∈ F, size (χ (diff α m x)) = d}
  have hb : BddAbove S := by
    refine ⟨1 / 4, ?_⟩
    rintro _ ⟨m, hm, x, hx, rfl⟩
    exact (h m hm x hx).1.le
  have hd (m : M) (hm : m ∈ P) (x : A) (hx : x ∈ F) :
      size (χ (diff α m x)) ≤ sSup S :=
    le_csSup hb ⟨m, hm, x, hx, rfl⟩
  have hbound : sSup S ≤ 44 / 49 * sSup S := by
    refine csSup_le ⟨_, 1, P.one_mem, 1, hF, rfl⟩ ?_
    rintro _ ⟨m, hm, x, hx, rfl⟩
    obtain ⟨he, hx', hx''⟩ := h m hm x hx
    have h₁ := hd (m ^ 2) (P.pow_mem hm _) x hx
    rw [diff_sq, map_mul, map_pow] at h₁
    have h₂ := hd m hm _ hx''
    have heq : χ (diff α m (diff α m x ^ 2)) = χ (diff α m (diff α m x)) ^ 2 := by
      simp only [diff, map_div, map_pow, div_pow]
    rw [heq] at h₂
    have h₃ := size_sq _ (h m hm _ hx').1
    have h₄ := size_sq _ he
    have h₅ := size_le (χ (diff α m x) ^ 2) (χ (diff α m (diff α m x)))
    linarith
  intro m hm x hx
  have hz : ‖(χ (diff α m x) : ℂ) - 1‖ = 0 :=
    le_antisymm ((hd m hm x hx).trans (by linarith)) (norm_nonneg _)
  have hχ : χ (diff α m x) = 1 := Circle.ext (sub_eq_zero.mp (norm_eq_zero.mp hz))
  rw [diff, map_div] at hχ
  exact div_eq_one.mp hχ

variable [TopologicalSpace M] [IsTopologicalGroup M] [LocallyCompactSpace M]
    [TopologicalSpace A] [IsTopologicalGroup A]

/-- A small open subgroup fixes the given character on all elements of any specified
compact identity neighborhood. -/
theorem fixed_on_compact
    (hα : Continuous fun p : M × A => α p.1 p.2)
    (h₀ : ∀ m ∈ connectedComponent (1 : M), ∀ a : A, α m a = a)
    (χ : ContinuousMonoidHom A Circle) (F : Set A) (hc : IsCompact F) (hn : F ∈ 𝓝 1) :
    ∃ P : Subgroup M, (P : Set M) ∈ 𝓝 (1 : M) ∧
      ∀ m ∈ P, ∀ x ∈ F, χ (α m x) = χ x := by
  let W := {x : A | size (χ x) < 1 / 4 ∧ x ∈ interior F ∧ x ^ 2 ∈ interior F}
  have hW : IsOpen W := by
    have hs : Continuous fun x => size (χ x) :=
      ((continuous_subtypeVal.comp χ.continuous).sub continuous_const).norm
    exact (isOpen_lt hs continuous_const).inter (isOpen_interior.inter
      (isOpen_interior.preimage (continuous_id.pow 2)))
  have h1 : 1 ∈ W := by
    have hi := mem_interior_iff_mem_nhds.mpr hn
    simp only [size, one_div, mem_ofPred_eq, map_one, Circle.coe_one, sub_self, norm_zero, inv_pos,
        Nat.ofNat_pos, hi, one_pow, and_self, W]
  have hd : Continuous (fun p : M × A => diff α p.1 p.2) := hα.div' continuous_snd
  obtain ⟨U, V, hU, -, h1U, hFV, huv⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (1 : M))) hc (hW.preimage hd) (by
      rintro ⟨m, x⟩ ⟨hm, -⟩
      change diff α m x ∈ W
      simpa only [diff, show m = 1 from hm, map_one, MulAut.one_apply, div_self'] using h1)
  obtain ⟨P, hP, hp⟩ := exists_subgroup_mod_component (hU.mem_nhds (h1U (mem_singleton 1)))
  refine ⟨P, hP, fixed α χ.toMonoidHom P F (mem_of_mem_nhds hn) ?_⟩
  intro m hm x hx
  obtain ⟨u, hu, he⟩ := hp m hm
  have hm' : α m x = α u x := by
    calc
      _ = α (u * (u⁻¹ * m)) x := by rw [mul_inv_cancel_left]
      _ = _ := by rw [map_mul, MulAut.mul_apply, h₀ _ he x]
  have hmem : diff α m x ∈ W := by
    rw [diff, hm']
    exact huv (mk_mem_prod hu (hFV hx))
  exact ⟨hmem.1, interior_subset hmem.2.1, interior_subset hmem.2.2⟩

/-- The value of a character on a fixed orbit is locally constant as a function of
the acting group element. -/
theorem locallyConstant_orbit [LocallyCompactSpace A]
    (hα : Continuous fun p : M × A => α p.1 p.2)
    (h₀ : ∀ m ∈ connectedComponent (1 : M), ∀ a : A, α m a = a)
    (χ : ContinuousMonoidHom A Circle) (x : A) :
    IsLocallyConstant fun m => χ (α m x) := by
  apply (IsLocallyConstant.iff_eventually_eq _).mpr
  intro m
  obtain ⟨F, hc, hn⟩ := exists_compact_mem_nhds (1 : A)
  obtain ⟨P, hP, hp⟩ := fixed_on_compact α hα h₀ χ (insert (α m x) F)
    (hc.insert _) (mem_of_superset hn (subset_insert _ _))
  have hm : Tendsto (fun u => u * m⁻¹) (𝓝 m) (𝓝 1) := by
    simpa only [mul_inv_cancel] using (continuous_mul_const m⁻¹).tendsto m
  filter_upwards [hm hP] with u hu
  simpa only [← MulAut.mul_apply, ← map_mul,
      inv_mul_cancel_right] using hp (u * m⁻¹) hu (α m x) (mem_insert _ _)

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_006

-- Source: TbeOp0322/Cover/Pair.lean
section _Consolidated_007

/-!
# Lifted unipotent subgroups

We lift the two elementary one-parameter subgroups of the special linear group.
Uniqueness of lifts proves their additive laws and the Weyl relation on positive
parameters. The fourth power of the unit Weyl element shifts the angle by one
full turn, so its cyclic subgroup has noncompact closure.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Matrix Complex Set Topology
open scoped MatrixGroups UpperHalfPlane Real

namespace Cover

local notation "ι" => UpperHalfPlane.I

private theorem lift_unique {X : Type} [TopologicalSpace X] [PreconnectedSpace X]
    {f g : X → Cover} (hf : Continuous f) (hg : Continuous g) (hb : ∀ x, (f x).base = (g x).base)
    (x : X) (hx : f x = g x) (y : X) : f y = g y := by
  refine ext (hb y) (equal_lifts (continuous_angle.comp hf) (continuous_angle.comp hg)
    (fun z ↦ ?_) x (congrArg angle hx) y)
  simp only [Function.comp_apply, base_angle, hb]

/-- Upper triangular root matrix. -/
def upper (t : ℝ) : SL(2, ℝ) := ⟨!![1, t; 0, 1], by simp [det_fin_two]⟩
/-- Lower triangular root matrix. -/
def lower (t : ℝ) : SL(2, ℝ) := ⟨!![1, 0; t, 1], by simp [det_fin_two]⟩

private theorem upper_val (t : ℝ) : factor (upper t) ι = 1 := by
  change (0 : ℂ) * (ι : ℂ) + 1 = _
  simp only [UpperHalfPlane.coe_I, zero_mul, zero_add]
private theorem lower_val (t : ℝ) : factor (lower t) ι = (t : ℂ) * I + 1 := by
  change (t : ℂ) * (ι : ℂ) + ((1 : ℝ) : ℂ) = _
  simp only [UpperHalfPlane.coe_I, ofReal_one]

/-- The lift of the upper triangular root subgroup. -/
def x (t : ℝ) : Cover := ⟨(upper t, 0), by simp only [Real.Angle.coe_zero, upper_val, arg_one]⟩
/-- The lift of the lower triangular root subgroup. -/
def y (t : ℝ) : Cover := ⟨(lower t, (factor (lower t) ι).arg), rfl⟩

@[simp] theorem x_base (t : ℝ) : (x t).base = upper t := rfl
@[simp] theorem y_base (t : ℝ) : (y t).base = lower t := rfl

theorem continuous_x : Continuous x := by
  apply continuous_pair
  · change Continuous upper
    refine continuous_induced_rng.mpr (continuous_matrix ?_)
    intro i j
    fin_cases i <;> fin_cases j <;> first | exact continuous_id | exact continuous_const
  · exact continuous_const

theorem continuous_y : Continuous y := by
  apply continuous_pair
  · change Continuous lower
    refine continuous_induced_rng.mpr (continuous_matrix ?_)
    intro i j
    fin_cases i <;> fin_cases j <;> first | exact continuous_id | exact continuous_const
  · change Continuous fun t ↦ (factor (lower t) ι).arg
    simp_rw [lower_val]
    apply continuousOn_arg.comp_continuous
    · fun_prop
    · intro t
      simp only [mem_slitPlane_iff, add_re, mul_re, ofReal_re, I_re, mul_zero, ofReal_im, I_im,
          mul_one, sub_self, one_re, zero_add, zero_lt_one, add_im, mul_im, add_zero, one_im,
          ne_eq, true_or]

@[simp] theorem x_zero : x 0 = 1 := by
  refine ext ?_ rfl
  apply SpecialLinearGroup.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [upper]

@[simp] theorem y_zero : y 0 = 1 := by
  refine ext ?_ ?_
  · apply SpecialLinearGroup.ext
    intro i j
    fin_cases i <;> fin_cases j <;> simp [lower]
  · change (factor (lower 0) ι).arg = 0
    simp only [lower_val, ofReal_zero, zero_mul, zero_add, arg_one]

theorem x_add (s t : ℝ) : x (s+t) = x s * x t := by
  refine lift_unique (f := fun r ↦ x (s+r)) (g := fun r ↦ x s * x r)
    (continuous_x.comp (continuous_const.add continuous_id))
    (continuous_const.mul continuous_x) (fun r ↦ ?_) 0 (by simp) t
  rw [base_mul, x_base, x_base, x_base]
  apply Subtype.ext
  change !![1, s+r; 0, 1] = !![1, s; 0, 1] * !![1, r; 0, 1]
  simp only [cons_mul, Nat.succ_eq_add_one, Nat.reduceAdd, vecMul_cons, head_cons, one_smul,
      tail_cons, smul_cons, smul_eq_mul, mul_zero, mul_one, Matrix.smul_empty, empty_vecMul,
      add_zero, add_comm, add_cons, zero_add, empty_add_empty, Matrix.symm_of, zero_smul,
      Matrix.empty_mul, coe_rowEquiv, row_of]

theorem y_add (s t : ℝ) : y (s+t) = y s * y t := by
  refine lift_unique (f := fun r ↦ y (s+r)) (g := fun r ↦ y s * y r)
    (continuous_y.comp (continuous_const.add continuous_id))
    (continuous_const.mul continuous_y) (fun r ↦ ?_) 0 (by simp) t
  rw [base_mul, y_base, y_base, y_base]
  apply Subtype.ext
  change !![1, 0; s+r, 1] = !![1, 0; s, 1] * !![1, 0; r, 1]
  simp only [cons_mul, Nat.succ_eq_add_one, Nat.reduceAdd, vecMul_cons, head_cons, one_smul,
      tail_cons, zero_smul, empty_vecMul, add_zero, Matrix.symm_of, smul_cons, smul_eq_mul,
      mul_one, mul_zero, Matrix.smul_empty, add_cons, zero_add, empty_add_empty, Matrix.empty_mul,
      coe_rowEquiv, row_of]

private theorem weyl_base (t : ℝ) (ht : t ≠ 0) :
    ((weyl x y t).base : Matrix (Fin 2) (Fin 2) ℝ) = !![0, t; -t⁻¹, 0] := by
  simp only [weyl, base_mul, x_base, y_base]
  change !![(1 : ℝ), t; 0, 1] * !![1, 0; -t⁻¹, 1] * !![1, t; 0, 1] = _
  simp only [cons_mul, Nat.succ_eq_add_one, Nat.reduceAdd, vecMul_cons, head_cons, one_smul,
      tail_cons, smul_cons, smul_eq_mul, mul_neg, ne_eq, ht, not_false_eq_true, mul_inv_cancel₀,
      mul_one, Matrix.smul_empty, empty_vecMul, add_zero, add_cons, add_neg_cancel, zero_add,
      empty_add_empty, Matrix.symm_of, zero_smul, Matrix.empty_mul, coe_rowEquiv, row_of, mul_zero,
      neg_smul, inv_mul_cancel₀, neg_cons, Matrix.neg_empty, neg_add_cancel]

/-- The Weyl relation holds on the positive ray by uniqueness of lifts. -/
theorem weyl_relation (t : ℝ) (ht : 0 < t) :
    weyl x y t * (weyl x y 1)⁻¹ * weyl x y t = weyl x y (t ^ 2) := by
  let w (z : Ioi (0 : ℝ)) := weyl x y z.val
  have hw : Continuous w :=
    ((continuous_x.comp continuous_subtypeVal).mul
      (continuous_y.comp (continuous_subtypeVal.inv₀
        (fun a : Ioi (0 : ℝ) ↦ a.property.ne')).neg)).mul
      (continuous_x.comp continuous_subtypeVal)
  let t₂ (z : Ioi (0 : ℝ)) : Ioi (0 : ℝ) := ⟨z.val ^ 2, pow_pos z.property _⟩
  have ht₂ : Continuous t₂ := (continuous_subtypeVal.pow 2).subtype_mk _
  have : PreconnectedSpace (Ioi (0 : ℝ)) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioi
  refine lift_unique (f := fun z ↦ w z * (weyl x y 1)⁻¹ * w z) (g := w ∘ t₂)
    ((hw.mul continuous_const).mul hw) (hw.comp ht₂) (fun z ↦ ?_) ⟨1, one_pos⟩ ?_ ⟨t, ht⟩
  · simp only [w, Function.comp_apply, t₂, base_mul, base_inv]
    apply Subtype.ext
    rw [SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_mul,
      SpecialLinearGroup.coe_inv, weyl_base _ one_ne_zero, weyl_base _ z.property.ne',
      weyl_base _ (pow_ne_zero _ z.property.ne'), adjugate_fin_two]
    simp only [inv_one, Fin.isValue, of_apply, cons_val', cons_val_one, cons_val_fin_one,
        cons_val_zero, neg_neg, cons_mul, Nat.succ_eq_add_one, Nat.reduceAdd, vecMul_cons,
        head_cons, zero_smul, tail_cons, smul_cons, smul_eq_mul, mul_one, mul_zero,
        Matrix.smul_empty, empty_vecMul, add_zero, zero_add, Matrix.symm_of, neg_smul, mul_neg,
        neg_cons, neg_zero, Matrix.neg_empty, Matrix.empty_mul, coe_rowEquiv, row_of, pow_two,
        _root_.mul_inv_rev]
  · simp only [mul_inv_cancel, one_mul, Function.comp_apply, one_pow, w, t₂]

private theorem weyl_angle : (weyl x y 1).angle = -(π / 2) := by
  have h (z : ℍ) : (x 1).lift z = 0 := by
    have hk : factor (upper 1) z = 1 := by
      change (0 : ℂ) * z + 1 = 1
      simp only [zero_mul, zero_add]
    simp only [lift, x_base, hk, upper_val, div_one, arg_one, add_zero]
    rfl
  have he : factor (lower (-1)) ((x 1).base • ι) = -I := by
    change ((-1 : ℝ) : ℂ) * (((x 1).base • ι : ℍ) : ℂ) + 1 = -I
    rw [UpperHalfPlane.coe_specialLinearGroup_apply, x_base]
    simp only [ofReal_neg, ofReal_one, Algebra.algebraMap_self, upper, Fin.isValue, of_apply,
        cons_val', cons_val_zero, cons_val_fin_one, RingHom.id_apply, UpperHalfPlane.coe_I,
        one_mul, cons_val_one, ofReal_zero, zero_mul, zero_add, div_one, neg_mul, neg_add_rev,
        neg_add_cancel_comm]
  simp only [weyl, inv_one, angle_mul, lift_mul, h, zero_add]
  have hy : (y (-1)).angle = (factor (lower (-1)) ι).arg := rfl
  have hx : (x 1).angle = 0 := rfl
  rw [hx, add_zero]
  have ha (z : ℍ) : (y (-1)).lift z = (factor (lower (-1)) z).arg := by
    have hb (w : ℍ) : factor (lower (-1)) w ∈ slitPlane := by
      apply mem_slitPlane_iff.mpr
      right
      change (((-1 : ℝ) : ℂ) * (w : ℂ) + 1).im ≠ 0
      simpa only [ofReal_neg, ofReal_one, neg_mul, one_mul, add_im, neg_im, UpperHalfPlane.coe_im,
          one_im, add_zero, ne_eq, neg_eq_zero] using neg_ne_zero.mpr w.im_ne_zero
    refine equal_lifts (f := (y (-1)).lift) (g := fun w ↦ (factor (lower (-1)) w).arg)
      (continuous_lift continuous_const continuous_id)
      (continuousOn_arg.comp_continuous
        (continuous_factor.comp (continuous_const.prodMk continuous_id)) hb)
      (fun w ↦ lift_angle _ w) ι ((lift_I _).trans hy) z
  rw [ha, he, arg_neg_I]

private theorem weyl_fixed : (weyl x y 1).base • ι = ι := by
  apply UpperHalfPlane.ext
  rw [UpperHalfPlane.coe_specialLinearGroup_apply, weyl_base _ one_ne_zero]
  simp only [Algebra.algebraMap_self, inv_one, Fin.isValue, of_apply, cons_val', cons_val_zero,
      cons_val_fin_one, RingHom.id_apply, ofReal_zero, UpperHalfPlane.coe_I, zero_mul,
      cons_val_one, ofReal_one, zero_add, ofReal_neg, neg_mul, one_mul, add_zero, one_div, inv_neg,
      inv_I, neg_neg]

private theorem weyl_angle_pow (n : ℕ) : (weyl x y 1 ^ n).angle = -(n * (π / 2)) := by
  induction n with
  | zero => simp only [pow_zero, angle_one, CharP.cast_eq_zero, zero_mul, neg_zero]
  | succ n ih =>
    rw [pow_succ, angle_mul, weyl_fixed, lift_I, ih, weyl_angle, Nat.cast_succ]
    ring

/-- The fourth power generates a group with noncompact closure. -/
theorem weyl_unbounded :
    ¬ IsCompact (closure (Subgroup.zpowers (weyl x y 1 ^ 4) : Set Cover)) := by
  intro hc
  obtain ⟨b, hb⟩ := hc.bddBelow_image continuous_angle.continuousOn
  obtain ⟨n, hn⟩ := exists_nat_gt (-b / (π / 2))
  rw [div_lt_iff₀ (by positivity)] at hn
  have hmem : (weyl x y 1 ^ 4) ^ n ∈ Subgroup.zpowers (weyl x y 1 ^ 4) :=
    Subgroup.pow_mem _ (Subgroup.mem_zpowers _) _
  have h := hb (mem_image_of_mem _ (subset_closure hmem))
  rw [← pow_mul, weyl_angle_pow, Nat.cast_mul, Nat.cast_ofNat] at h
  nlinarith [Real.pi_pos, Nat.cast_nonneg (α := ℝ) n]

end Cover

open Cover in
/-- Lifted real root subgroups with unbounded fourth power of the Weyl element. -/
def coverPair : RootPair Cover where
  x := x
  y := y
  continuous_x := continuous_x
  continuous_y := continuous_y
  x_add := x_add
  y_add := y_add
  weyl_mul := weyl_relation
  unbounded := weyl_unbounded

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_007

-- Source: TbeOp0322/Kernel.lean
section _Consolidated_008

/-!
# The fourth power of the lifted Weyl element is invisible to linear representations

Under a continuous homomorphism into a complex Banach algebra the two one-parameter
subgroups are exponential. Thus the image of `w(exp z)` extends to an entire function of
`z`. Its doubling relation on the real axis extends to `πi` and forces the fourth power of
`w(1)` to be represented by the identity. This gives the inclusion needed from the
representation kernel computation in Stroppel, *Kernels of linear representations of Lie
groups, locally compact groups, and pro-Lie groups*, Example 4.2, by an argument using
one complex variable.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open NormedSpace
open scoped Real

variable {G D : Type*} [Group G]
    [NormedRing D] [NormedAlgebra ℂ D] [CompleteSpace D]

/-- Each additive one-parameter subgroup sends zero to the identity. -/
theorem root_zero {f : ℝ → G} (h : ∀ s t, f (s + t) = f s * f t) : f 0 = 1 := by
  exact mul_left_cancel (a := f 0) (by simpa only [zero_add, mul_one] using (h 0 0).symm)

private theorem root_neg {f : ℝ → G} (h : ∀ s t, f (s + t) = f s * f t) (t : ℝ) :
    f (-t) = (f t)⁻¹ := by
  exact (inv_eq_of_mul_eq_one_right (by rw [← h, add_neg_cancel, root_zero h])).symm

variable [TopologicalSpace G]

omit [TopologicalSpace G] in
private theorem weyl_neg {x y : ℝ → G}
    (ha : ∀ s t, x (s + t) = x s * x t) (hb : ∀ s t, y (s + t) = y s * y t) :
    weyl x y (-1) = (weyl x y 1)⁻¹ := by
  simp only [weyl, inv_neg, inv_one, neg_neg, root_neg ha, root_neg hb,
    mul_inv_rev, inv_inv, mul_assoc]

private theorem complex_parameter (ρ : G →* D) (hc : Continuous ρ)
    {f : ℝ → G} (hf : Continuous f) (ha : ∀ s t, f (s + t) = f s * f t) :
    ∃ X : D, ∀ t : ℝ, ρ (f t) = exp ((t : ℂ) • X) := by
  let : NormedAlgebra ℝ D := NormedAlgebra.restrictScalars ℝ ℂ D
  exact one_parameter_exp (ρ ∘ f) (hc.comp hf) (by simp only [comp_apply, root_zero ha, map_one])
    (fun s t => by simp only [comp_apply, ha, map_mul])

omit [CompleteSpace D] in
private theorem entire_eq {u v : ℂ → D} (hu : AnalyticOnNhd ℂ u univ)
    (hv : AnalyticOnNhd ℂ v univ) (he : ∀ t : ℝ, u t = v t) : u = v := by
  have ht : Tendsto Complex.ofReal (𝓝[≠] (0 : ℝ)) (𝓝[≠] (0 : ℂ)) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · simpa using (Complex.continuous_ofReal.tendsto 0).mono_left
        (nhdsWithin_le_nhds (s := ({0} : Set ℝ)ᶜ))
    · filter_upwards [self_mem_nhdsWithin] with t ht
      exact Complex.ofReal_ne_zero.mpr ht
  exact hu.eq_of_frequently_eq hv (ht.frequently (Eventually.of_forall he).frequently)

/-- Every continuous representation into a complex Banach algebra kills the fourth power
of the lifted Weyl element. -/
theorem kills_weyl_fourth {x y : ℝ → G} (hcx : Continuous x) (hcy : Continuous y)
    (ha : ∀ s t, x (s + t) = x s * x t) (hb : ∀ s t, y (s + t) = y s * y t)
    (hmul : ∀ t : ℝ, 0 < t → weyl x y t * (weyl x y 1)⁻¹ * weyl x y t = weyl x y (t ^ 2))
    (ρ : G →* D) (hc : Continuous ρ) : ρ (weyl x y 1 ^ 4) = 1 := by
  obtain ⟨X, hx⟩ := complex_parameter ρ hc hcx ha
  obtain ⟨Y, hy⟩ := complex_parameter ρ hc hcy hb
  let w : ℂ → D := fun t => exp (t • X) * exp (-(t⁻¹) • Y) * exp (t • X)
  have hw (t : ℝ) : w t = ρ (weyl x y t) := by
    simp only [w, weyl, map_mul, hx, hy, Complex.ofReal_neg, Complex.ofReal_inv]
  let W := w ∘ Complex.exp
  have hW (z : ℂ) : AnalyticAt ℂ W z := by
    have hu : AnalyticAt ℂ (fun z => exp (Complex.exp z • X)) z :=
      (exp_analytic _).comp (analyticAt_cexp.smul analyticAt_const)
    have hv : AnalyticAt ℂ (fun z => exp (-(Complex.exp z)⁻¹ • Y)) z :=
      (exp_analytic _).comp ((analyticAt_cexp.inv (Complex.exp_ne_zero z)).neg.smul
        analyticAt_const)
    exact (hu.mul hv).mul hu
  let a := weyl x y 1
  have he : (fun z => W z * ρ a⁻¹ * W z) = fun z => W (z + z) := by
    refine entire_eq (fun z _ => ((hW z).mul analyticAt_const).mul (hW z))
      (fun z _ => (hW _).comp (analyticAt_id.add analyticAt_id)) ?_
    intro t
    simp only [W, comp_apply, ← Complex.ofReal_add, ← Complex.ofReal_exp, hw,
      Real.exp_add, ← sq, ← map_mul]
    exact congrArg ρ (hmul _ (Real.exp_pos t))
  have hm : W (π * Complex.I) = ρ a⁻¹ := by
    change w (Complex.exp _) = _
    rw [Complex.exp_pi_mul_I, ← Complex.ofReal_one, ← Complex.ofReal_neg, hw, weyl_neg ha hb]
  have hp : W (π * Complex.I + π * Complex.I) = ρ a := by
    change w (Complex.exp _) = _
    rw [Complex.exp_add, Complex.exp_pi_mul_I, neg_mul_neg, one_mul, ← Complex.ofReal_one, hw]
  have hi : ρ (a⁻¹ * a⁻¹ * a⁻¹) = ρ a := by
    simpa only [hm, hp, map_mul] using congrFun he (π * Complex.I)
  have hd := congrArg (fun v => v * ρ (a * a * a)) hi
  change ρ (a ^ 4) = 1
  simpa only [← map_mul, mul_assoc, inv_mul_cancel_left, inv_mul_cancel, map_one,
    pow_succ, pow_zero, one_mul] using hd.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_008

-- Source: TbeOp0322/Average.lean
section _Consolidated_009

/-!
# Averaging a strongly continuous representation over a compact neighborhood

The operator obtained by integrating each vector's translates commutes with everything
commuting with the representation. Its orbit is continuous in the operator norm, because
the translations of an indicator function vary continuously in `L¹`. The construction does
not assume a countable base or σ-compactness of the group.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open MeasureTheory

section Averaging

variable {G E : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsHaarMeasure]
    [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    (π : G →* (E →L[ℂ] E)) (hc : ∀ v, Continuous fun x => π x v)
    (hn : ∀ x v, ‖π x v‖ = ‖v‖) {K : Set G} (hK : IsCompact K)

private noncomputable def average : E →L[ℂ] E :=
  LinearMap.mkContinuous
    { toFun := fun v => ∫ x in K, π x v ∂μ
      map_add' := fun u v => by
        simp only [map_add]
        exact integral_add ((hc u).continuousOn.integrableOn_compact hK)
          ((hc v).continuousOn.integrableOn_compact hK)
      map_smul' := fun c v => by
        simp only [map_smul, RingHom.id_apply]
        exact integral_smul c (fun x => π x v) }
    (μ.real K) (fun v => by
      rw [mul_comm]
      exact norm_setIntegral_le_of_norm_le_const hK.measure_lt_top
        (fun x _ => (hn x v).le))

omit [IsTopologicalGroup G] in
private theorem commute_average (u : E →L[ℂ] E) (hu : ∀ x, π x * u = u * π x) :
    u * average μ π hc hn hK = average μ π hc hn hK * u := by
  ext v
  change u (∫ x in K, π x v ∂μ) = ∫ x in K, π x (u v) ∂μ
  rw [← u.integral_comp_comm ((hc v).continuousOn.integrableOn_compact hK)]
  exact integral_congr_ae (Eventually.of_forall fun x => congrArg (fun f : E →L[ℂ] E => f v)
    (hu x).symm)

omit [T2Space G] in
/-- Strong continuity of translation on `Lᵖ` for finite `p`. -/
theorem continuous_translate [LocallyCompactSpace G] [μ.InnerRegularCompactLTTop]
    {p : ENNReal} [Fact (1 ≤ p)]
    (hp : p ≠ ⊤) (u : Lp ℂ p μ) :
    Continuous fun a : G => Lp.compMeasurePreserving (a⁻¹ * ·)
      (measurePreserving_mul_left μ a⁻¹) u := by
  let F : G → C(G, G) := fun a => ⟨(a⁻¹ * ·), continuous_const_mul _⟩
  have hf : Continuous F := ContinuousMap.continuous_of_continuous_uncurry _
    (continuous_fst.inv.mul continuous_snd)
  exact continuous_const.compMeasurePreservingLp hf _ hp

private noncomputable def weight (a : G) : Lp ℂ 1 μ :=
  Lp.compMeasurePreserving (a⁻¹ * ·) (measurePreserving_mul_left μ a⁻¹)
    (indicatorConstLp 1 hK.measurableSet hK.measure_lt_top.ne (1 : ℂ))

omit [CompleteSpace E] in
private theorem weighted_ae (a : G) (v : E) :
    (fun x => weight μ hK a x • π x v) =ᵐ[μ]
      (K.indicator fun y => π a (π y v)) ∘ (a⁻¹ * ·) := by
  let w := indicatorConstLp 1 hK.measurableSet hK.measure_lt_top.ne (1 : ℂ) (μ := μ)
  have hw : ⇑w =ᵐ[μ] K.indicator (fun _ => (1 : ℂ)) := indicatorConstLp_coeFn
  have hm := measurePreserving_mul_left μ a⁻¹
  filter_upwards [Lp.coeFn_compMeasurePreserving w hm, hm.quasiMeasurePreserving.ae_eq_comp hw]
    with x h₁ h₂
  change weight μ hK a x = _ at h₁
  rw [h₁.trans h₂]
  by_cases h : a⁻¹ * x ∈ K
  · simp only [comp_apply, indicator_of_mem h, one_smul]
    rw [← mul_apply_eq_comp, ← map_mul, mul_inv_cancel_left]
  · simp only [comp_apply, h, not_false_eq_true, indicator_of_notMem, zero_smul]

omit [CompleteSpace E] in
include hc in
private theorem weighted_integrable (a : G) (v : E) :
    Integrable (fun x => weight μ hK a x • π x v) μ := by
  have h : IntegrableOn (fun y => π a (π y v)) K μ :=
    ((π a).continuous.comp (hc v)).continuousOn.integrableOn_compact hK
  exact ((measurePreserving_mul_left μ a⁻¹).integrable_comp_of_integrable
    (h.integrable_indicator hK.measurableSet)).congr (weighted_ae μ π hK a v).symm

private theorem average_shift (a : G) (v : E) :
    (π a * average μ π hc hn hK) v = ∫ x, weight μ hK a x • π x v ∂μ := by
  change π a (∫ x in K, π x v ∂μ) = _
  rw [← (π a).integral_comp_comm ((hc v).continuousOn.integrableOn_compact hK),
    ← integral_indicator hK.measurableSet, integral_congr_ae (weighted_ae μ π hK a v)]
  exact ((measurePreserving_mul_left μ a⁻¹).integral_comp
    (MeasurableEquiv.mulLeft a⁻¹).measurableEmbedding _).symm

private theorem average_dist (a b : G) :
    dist (π a * average μ π hc hn hK) (π b * average μ π hc hn hK) ≤
      dist (weight μ hK a) (weight μ hK b) := by
  rw [dist_eq_norm, dist_eq_norm]
  apply ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _)
  intro v
  rw [sub_apply, average_shift, average_shift,
    ← integral_sub (weighted_integrable μ π hc hK a v) (weighted_integrable μ π hc hK b v),
    L1.norm_eq_integral_norm, ← integral_mul_const]
  refine (norm_integral_le_integral_norm _).trans (integral_congr_ae ?_).le
  filter_upwards [Lp.coeFn_sub (weight μ hK a) (weight μ hK b)] with x hx
  rw [← sub_smul, norm_smul, hn, hx]
  rfl

variable [LocallyCompactSpace G] [μ.InnerRegularCompactLTTop]

private theorem continuous_average :
    Continuous fun a => π a * average μ π hc hn hK := by
  have hw : Continuous (weight μ hK) := continuous_translate μ ENNReal.one_ne_top _
  refine Metric.continuous_iff'.mpr fun b ε hε => ?_
  filter_upwards [Metric.continuous_iff'.mp hw b ε hε] with a ha
  exact (average_dist μ π hc hn hK a b).trans_lt ha

omit [μ.InnerRegularCompactLTTop] [IsTopologicalGroup G] in
include hc hn in
private theorem exists_average (v : E) (hv : v ≠ 0) :
    ∃ (K : Set G) (hK : IsCompact K), average μ π hc hn hK v ≠ 0 := by
  have hp := norm_pos_iff.mpr hv
  let U := {x : G | ‖π x v - v‖ < ‖v‖ / 2}
  have hu : IsOpen U := isOpen_lt ((hc v).sub continuous_const).norm continuous_const
  have h1 : 1 ∈ U := by
    change ‖π 1 v - v‖ < ‖v‖ / 2
    simpa only [map_one, one_apply_eq_self, sub_self, norm_zero, Nat.ofNat_pos,
        div_pos_iff_of_pos_right, norm_pos_iff, ne_eq] using hp
  obtain ⟨K, hK, hi, hs⟩ := exists_compact_subset hu h1
  have hm : 0 < μ.real K := ENNReal.toReal_pos
    (μ.measure_pos_of_mem_nhds (mem_interior_iff_mem_nhds.mp hi)).ne' hK.measure_lt_top.ne
  refine ⟨K, hK, fun hz => ?_⟩
  have h : ‖∫ x in K, π x v - v ∂μ‖ ≤ ‖v‖ / 2 * μ.real K :=
    norm_setIntegral_le_of_norm_le_const hK.measure_lt_top (fun x hx => le_of_lt (hs hx))
  change ∫ x in K, π x v ∂μ = 0 at hz
  rw [integral_sub ((hc v).continuousOn.integrableOn_compact hK)
    (continuousOn_const.integrableOn_compact hK), hz, setIntegral_const, zero_sub, norm_neg,
    norm_smul, Real.norm_of_nonneg hm.le] at h
  nlinarith [mul_pos hp hm]

end Averaging

/-- A strongly continuous unitary representation of a locally compact abelian group that moves
one vector at `g` yields a continuous character nontrivial at `g`. -/
theorem character_of_unitary {G E : Type*} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [LocallyCompactSpace G]
    [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsHaarMeasure]
    [μ.InnerRegularCompactLTTop] [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] (π : G →* (E →L[ℂ] E))
    (hc : ∀ v, Continuous fun x => π x v) (hn : ∀ x v, ‖π x v‖ = ‖v‖)
    (hπ : ∀ x, star (π x) = π x⁻¹) (g : G) (v : E) (hv : π g v ≠ v) :
    ∃ χ : ContinuousMonoidHom G Circle, χ g ≠ 1 := by
  obtain ⟨K, hK, h⟩ := exists_average μ π hc hn (π g v - v) (sub_ne_zero.mpr hv)
  let T := average μ π hc hn hK
  have hT := commute_average μ π hc hn hK (π g) (fun x => (Commute.all x g).map π)
  refine character_of_commutant π hπ T (commute_average μ π hc hn hK)
    (continuous_average μ π hc hn hK) g ?_
  intro he
  apply h
  rw [map_sub, ← mul_apply_eq_comp, ← hT, he, sub_self]

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_009

-- Source: TbeOp0322/Regular.lean
section _Consolidated_010

/-!
# Left regular representation

Translations on complex Haar L² are unitary and strongly continuous. Here we give the
monoid homomorphism and elementary formulas for its matrix coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open MeasureTheory
open scoped ComplexInnerProductSpace

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

variable [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsHaarMeasure]

/-- The left regular representation on complex Haar L². -/
noncomputable def translation : G →* (Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ) where
  toFun a := (Lp.compMeasurePreservingₗᵢ ℂ (a⁻¹ * ·)
    (measurePreserving_mul_left μ a⁻¹)).toContinuousLinearMap
  map_one' := by
    ext v : 1
    change Lp.compMeasurePreserving ((1 : G)⁻¹ * ·)
      (measurePreserving_mul_left μ 1⁻¹) v = v
    simpa only [inv_one, one_mul, id_eq] using! Lp.compMeasurePreserving_id_apply v
  map_mul' a b := by
    ext v : 1
    have h := Lp.compMeasurePreserving_comp_apply v (measurePreserving_mul_left μ b⁻¹)
      (measurePreserving_mul_left μ a⁻¹)
    simp only [comp_def, ← mul_assoc, ← mul_inv_rev] at h
    exact h

/-- Each left translation is unitary. -/
theorem translation_star (a : G) : star (translation μ a) = translation μ a⁻¹ := by
  rw [ContinuousLinearMap.star_eq_adjoint]
  ext v : 1
  apply ext_inner_right ℂ
  intro u
  rw [ContinuousLinearMap.adjoint_inner_left]
  have h (p q : Lp ℂ 2 μ) :
      ⟪translation μ a p, translation μ a q⟫ = ⟪p, q⟫ :=
    (Lp.compMeasurePreservingₗᵢ ℂ _ (measurePreserving_mul_left μ a⁻¹)).inner_map_map p q
  rw [← h (translation μ a⁻¹ v) u, ← mul_apply_eq_comp, ← map_mul, mul_inv_cancel, map_one]
  rfl

/-- Translation preserves the norm. -/
theorem translation_norm (x : G) (v : Lp ℂ 2 μ) : ‖translation μ x v‖ = ‖v‖ :=
  (Lp.compMeasurePreservingₗᵢ ℂ _ (measurePreserving_mul_left μ x⁻¹)).norm_map v

/-- The left regular representation is strongly continuous. -/
theorem continuous_translation [LocallyCompactSpace G] [μ.InnerRegularCompactLTTop]
    (v : Lp ℂ 2 μ) : Continuous fun x => translation μ x v :=
  continuous_translate μ ENNReal.ofNat_ne_top v

/-- Shifting a test vector is equivalent to inversely shifting the other vector. -/
theorem translation_inner (x : G) (v w : Lp ℂ 2 μ) :
    ⟪translation μ x v, w⟫ = ⟪v, translation μ x⁻¹ w⟫ := by
  rw [← translation_star, ContinuousLinearMap.star_eq_adjoint,
    ContinuousLinearMap.adjoint_inner_right]

/-- A formula for the translated function. -/
theorem translation_ae (x : G) {v : Lp ℂ 2 μ} {f : G → ℂ} (hv : ⇑v =ᵐ[μ] f) :
    ⇑(translation μ x v) =ᵐ[μ] f ∘ (x⁻¹ * ·) := by
  have hm := measurePreserving_mul_left μ x⁻¹
  exact (Lp.coeFn_compMeasurePreserving v hm).trans (hm.quasiMeasurePreserving.ae_eq_comp hv)

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_010

-- Source: TbeOp0322/PeterWeyl.lean
section _Consolidated_011

/-!
# Compact groups admit normal kernels detecting each nonidentity element

For the left regular representation let `w` be a nonzero displacement by the
element to detect. Matrix coefficients against the orbit of `w` give a compact
intertwiner `A` into Haar L². We use the compact evaluation operator from
Lucas Wiman's abelian Peter–Weyl proof and its spectral approach. Here the
vector `A w` is nonzero by evaluation at one, so a nonzero eigenspace of
`A* A` detects the element. No commutativity of the group is needed.

In this finite-dimensional representation the operator norm is continuous
in the group parameter. A subgroup mapped close enough to the identity
lies in the kernel by the growth estimate for squaring.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Set Filter Topology MeasureTheory
open Module Module.End
open scoped ComplexInnerProductSpace
open TopologyByExample.OpenProblems.Solutions.CompactAbelian

section Operator

variable {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [CompactSpace H] [T2Space H] [MeasurableSpace H] [BorelSpace H]
    (μ : Measure H) [μ.IsHaarMeasure]

private theorem moved_regular (x : H) (hx : x ≠ 1) :
    ∃ v, translation μ x v ≠ v := by
  obtain ⟨g, h1, hx', _⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hx)
  let f : C(H, ℂ) := ⟨fun a ↦ g a, Complex.continuous_ofReal.comp g.continuous⟩
  let v := ContinuousMap.toLp 2 μ ℂ f
  have he : ⇑v =ᵐ[μ] f := ContinuousMap.coeFn_toLp μ f
  refine ⟨v, fun h ↦ ?_⟩
  have hw := translation_ae μ x he
  rw [h] at hw
  have hf := Measure.eq_of_ae_eq (he.symm.trans hw) f.continuous
    (f.continuous.comp (continuous_const_mul _))
  have h0 : g x = 0 := h1 (mem_singleton _)
  have hu : g 1 = 1 := hx' (mem_singleton _)
  simpa [f, h0, hu] using congrFun hf x

variable [μ.InnerRegularCompactLTTop]

private def orbitVector (w : Lp ℂ 2 μ) : C(H, Lp ℂ 2 μ) :=
  ⟨fun y ↦ translation μ y w, continuous_translation μ w⟩

private def orbitOperator (w : Lp ℂ 2 μ) : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  (ContinuousMap.toLp 2 μ ℂ).comp (evalCLM (orbitVector μ w))

omit [T2Space H] in
private theorem orbit_nonzero (w : Lp ℂ 2 μ) (hw : w ≠ 0) :
    orbitOperator μ w w ≠ 0 := by
  intro h
  have hz : evalCLM (orbitVector μ w) w = 0 :=
    ContinuousMap.toLp_injective (p := 2) (𝕜 := ℂ) μ (h.trans (map_zero _).symm)
  have he := DFunLike.congr_fun hz 1
  change ⟪translation μ 1 w, w⟫ = 0 at he
  rw [map_one, one_apply_eq_self] at he
  exact hw (inner_self_eq_zero.mp he)

omit [T2Space H] in
private theorem orbit_commute (w : Lp ℂ 2 μ) (a : H) :
    orbitOperator μ w * translation μ a = translation μ a * orbitOperator μ w := by
  ext v : 1
  apply Lp.ext
  have hv : ⇑(orbitOperator μ w v) =ᵐ[μ] ⇑(evalCLM (orbitVector μ w) v) :=
    ContinuousMap.coeFn_toLp μ _
  have ht := translation_ae μ a hv
  refine (ContinuousMap.coeFn_toLp (p := 2) (𝕜 := ℂ) μ
    (evalCLM (orbitVector μ w) (translation μ a v))).trans ?_
  refine EventuallyEq.trans (EventuallyEq.of_eq ?_) ht.symm
  funext b
  change ⟪translation μ b w, translation μ a v⟫ = ⟪translation μ (a⁻¹ * b) w, v⟫
  rw [map_mul, mul_apply_eq_comp, translation_inner μ a⁻¹, inv_inv]

omit [T2Space H] in
private theorem compact_commutant (w : Lp ℂ 2 μ) (hw : w ≠ 0) :
    ∃ T : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ, IsCompactOperator T ∧ IsSelfAdjoint T ∧
      T w ≠ 0 ∧ ∀ a, T * translation μ a = translation μ a * T := by
  let A := orbitOperator μ w
  have hc : IsCompactOperator A :=
    (isCompactOperator_evalCLM (orbitVector μ w)).clm_comp (ContinuousMap.toLp 2 μ ℂ)
  refine ⟨star A * A, hc.clm_comp (star A), ?_, ?_, ?_⟩
  · change star (star A * A) = star A * A
    rw [star_mul, star_star]
  · intro h
    apply orbit_nonzero μ w hw
    apply inner_self_eq_zero (𝕜 := ℂ) |>.mp
    change ⟪A w, A w⟫ = 0
    rw [← ContinuousLinearMap.adjoint_inner_right, ← ContinuousLinearMap.star_eq_adjoint,
      ← mul_apply_eq_comp, h, inner_zero_right]
  · intro a
    have ht : A * translation μ a⁻¹ = translation μ a⁻¹ * A := orbit_commute μ w _
    have he := congrArg star ht.symm
    rw [star_mul, star_mul, translation_star, inv_inv] at he
    rw [mul_assoc, show A * translation μ a = _ from orbit_commute μ w a,
      ← mul_assoc, he, mul_assoc]

end Operator

section Spectrum

variable {H E : Type} [Group H]
    [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

private theorem moved_space (π : H →* (E →L[ℂ] E)) (hu : ∀ a, star (π a) = π a⁻¹)
    (T : E →L[ℂ] E) (hc : IsCompactOperator T) (hs : IsSelfAdjoint T)
    (ht : ∀ a, T * π a = π a * T)
    (x : H) (v : E) (hv : T (π x v - v) ≠ 0) :
    ∃ V : Submodule ℂ E, FiniteDimensional ℂ V ∧ (∀ a, ∀ u ∈ V, π a u ∈ V) ∧
      ∃ u ∈ V, π x u ≠ u := by
  let w := π x v - v
  have moved : ∃ c : ℂ, c ≠ 0 ∧ ∃ u ∈ eigenspace (T : E →ₗ[ℂ] E) c, π x u ≠ u := by
    by_contra! he
    apply hv
    rw [← Submodule.mem_bot (R := ℂ),
      ← ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot hc hs.isSymmetric,
      ← Submodule.iInf_orthogonal, Submodule.mem_iInf]
    intro c
    rw [Submodule.mem_orthogonal]
    intro u hu'
    have htu : T u = c • u := mem_eigenspace_iff.mp hu'
    change ⟪u, T w⟫ = 0
    rw [← ContinuousLinearMap.adjoint_inner_left, ← ContinuousLinearMap.star_eq_adjoint,
      show star T = T from hs, htu, inner_smul_left]
    rcases eq_or_ne c 0 with rfl | h
    · simp only [map_zero, zero_mul]
    have hinv : π x⁻¹ u = u := by
      calc
        π x⁻¹ u = π x⁻¹ (π x u) := by rw [he c h u hu']
        _ = u := by rw [← mul_apply_eq_comp, ← map_mul, inv_mul_cancel, map_one, one_apply_eq_self]
    rw [show w = π x v - v from rfl, inner_sub_right, ← ContinuousLinearMap.adjoint_inner_left,
      ← ContinuousLinearMap.star_eq_adjoint, hu, hinv, sub_self, mul_zero]
  obtain ⟨c, hne, u, hu, hm⟩ := moved
  refine ⟨eigenspace (T : E →ₗ[ℂ] E) c,
    ContinuousLinearMap.finite_dimensional_eigenspace hc c hne, ?_, u, hu, hm⟩
  intro a y hy
  have hy' : T y = c • y := mem_eigenspace_iff.mp hy
  apply mem_eigenspace_iff.mpr
  change T (π a y) = _
  rw [← mul_apply_eq_comp, ht, mul_apply_eq_comp, hy', map_smul]

omit [CompleteSpace E] in
private theorem restrict_space [TopologicalSpace H] (π : H →* (E →L[ℂ] E))
    (hc : ∀ v, Continuous fun a ↦ π a v)
    (V : Submodule ℂ E) [FiniteDimensional ℂ V]
    (hi : ∀ a, ∀ u ∈ V, π a u ∈ V)
    (x : H) {u : E} (hu : u ∈ V) (hm : π x u ≠ u) :
    ∃ ρ : H →* (V →L[ℂ] V), Continuous ρ ∧ ρ x ≠ 1 := by
  let ρ : H →* (V →L[ℂ] V) :=
    { toFun := fun a ↦ (π a).restrict (hi a)
      map_one' := by
        ext v : 1
        apply Subtype.ext
        change π 1 v.val = v.val
        rw [map_one, one_apply_eq_self]
      map_mul' := by
        intro a b
        ext v : 1
        apply Subtype.ext
        change π (a * b) v.val = π a (π b v.val)
        rw [map_mul, mul_apply_eq_comp] }
  refine ⟨ρ, continuous_clm_apply.mpr (fun v ↦ (hc v.val).subtype_mk _), ?_⟩
  exact fun he ↦ hm (congrArg Subtype.val (DFunLike.congr_fun he (⟨u, hu⟩ : V)))

end Spectrum

section Detection

variable {H D : Type} [Group H] [NormedRing D] [NormedAlgebra ℝ D]

/-- A homomorphism into a real normed algebra with image close to one is trivial. -/
theorem trivial_of_small_image (ρ : H →* D) (h : ∀ x, ‖ρ x - 1‖ < (1 / 2 : ℝ))
    (x : H) : ρ x = 1 := by
  let f (y : H) := ‖ρ y - 1‖
  have hb : BddAbove (range f) :=
    ⟨1 / 2, by rintro _ ⟨y, rfl⟩; exact (h y).le⟩
  have hsup : (⨆ y, f y) ≤ (2 / 3 : ℝ) * ⨆ y, f y := by
    apply ciSup_le
    intro y
    have he : ρ (y * y) - 1 - (ρ y - 1) * (ρ y - 1) = (2 : ℝ) • (ρ y - 1) := by
      rw [map_mul, two_smul]
      noncomm_ring
    have hn := norm_sub_le (ρ (y * y) - 1) ((ρ y - 1) * (ρ y - 1))
    rw [he, norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)] at hn
    have hd : ‖ρ (y * y) - 1‖ ≤ ⨆ y, f y := le_ciSup hb (y * y)
    change ‖ρ y - 1‖ ≤ _
    nlinarith [norm_mul_le (ρ y - 1) (ρ y - 1), h y, norm_nonneg (ρ y - 1)]
  have hx : ‖ρ x - 1‖ ≤ ⨆ y, f y := le_ciSup hb x
  exact sub_eq_zero.mp (norm_eq_zero.mp (by linarith [norm_nonneg (ρ x - 1)]))

private theorem detector_of_rep [TopologicalSpace H]
    (ρ : H →* D) (hc : Continuous ρ) (x : H) (hx : ρ x ≠ 1) :
    ∃ W : Set H, IsOpen W ∧ 1 ∈ W ∧ ∃ N : Subgroup H, N.Normal ∧
      IsClosed (N : Set H) ∧ x ∉ N ∧ (N : Set H) ⊆ W ∧
      ∀ K : Subgroup H, (K : Set H) ⊆ W → K ≤ N := by
  let W := {y | ‖ρ y - 1‖ < (1 / 2 : ℝ)}
  refine ⟨W, isOpen_lt (hc.sub continuous_const).norm continuous_const,
    by norm_num [W], ρ.ker, inferInstance, isClosed_eq hc continuous_const, hx, ?_, ?_⟩
  · intro y hy
    have he := MonoidHom.mem_ker.mp hy
    norm_num [W, he]
  · intro K hK y hy
    exact trivial_of_small_image (ρ.comp K.subtype)
      (fun z ↦ hK z.property) (⟨y, hy⟩ : K)

end Detection

/-- A compact group has a closed normal subgroup missing `x` that contains every
subgroup lying in a suitable open neighborhood of that normal subgroup. -/
theorem compact_detector {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [CompactSpace H] [T2Space H] (x : H) (hx : x ≠ 1) :
    ∃ W : Set H, IsOpen W ∧ 1 ∈ W ∧ ∃ N : Subgroup H, N.Normal ∧
      IsClosed (N : Set H) ∧ x ∉ N ∧ (N : Set H) ⊆ W ∧
      ∀ K : Subgroup H, (K : Set H) ⊆ W → K ≤ N := by
  let : MeasurableSpace H := borel H
  have : BorelSpace H := ⟨rfl⟩
  let μ : Measure H := Measure.haar
  obtain ⟨v, hv⟩ := moved_regular μ x hx
  obtain ⟨T, hc, hs, hn, ht⟩ := compact_commutant μ _ (sub_ne_zero.mpr hv)
  obtain ⟨V, _, hi, u, hu, hm⟩ := moved_space (translation μ) (translation_star μ)
    T hc hs ht x v hn
  obtain ⟨ρ, hr, he⟩ := restrict_space (translation μ) (continuous_translation μ)
    V hi x hu hm
  exact detector_of_rep (D := V →L[ℂ] V) ρ hr x he

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_011

-- Source: TbeOp0322/Separation.lean
section _Consolidated_012

/-!
# Characters separate points of locally compact abelian groups

Use the regular representation on Haar `L²`. A compactly supported continuous function
detects any specified nonidentity element. Averaging a small set of translates then gives
an element of the double commutant which detects the same element and has norm-continuous
orbit, allowing us to apply Gelfand duality.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open MeasureTheory
open scoped ComplexInnerProductSpace

variable {G : Type*} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]

section Haar

variable [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsHaarMeasure]

private theorem moved [T2Space G] [LocallyCompactSpace G] (g : G) (hg : g ≠ 1) :
    ∃ v, translation μ g v ≠ v := by
  obtain ⟨f, hfg, hf1, hfc, -⟩ := exists_continuous_one_zero_of_isCompact
    isCompact_singleton isClosed_singleton (disjoint_singleton.mpr hg)
  let k : G → ℂ := Complex.ofReal ∘ f
  have hk : Continuous k := Complex.continuous_ofReal.comp f.continuous
  have hs : HasCompactSupport k := hfc.comp_left Complex.ofReal_zero
  have hl : MemLp k 2 μ := hk.memLp_of_hasCompactSupport hs
  let v := hl.toLp k
  refine ⟨v, fun he => ?_⟩
  have hv : ⇑v =ᵐ[μ] k := hl.coeFn_toLp
  have hm := measurePreserving_mul_left μ g⁻¹
  have ht : ⇑(translation μ g v) =ᵐ[μ] k ∘ (g⁻¹ * ·) :=
    (Lp.coeFn_compMeasurePreserving v hm).trans (hm.quasiMeasurePreserving.ae_eq_comp hv)
  rw [he] at ht
  have h := Measure.eq_of_ae_eq (hv.symm.trans ht) hk (hk.comp (continuous_const_mul _))
  have hg' : f g = 1 := hfg (mem_singleton _)
  have h1 : f 1 = 0 := hf1 (mem_singleton _)
  simpa [k, hg', h1] using congrFun h g

end Haar

/-- Continuous circle-valued characters separate points in every locally compact Hausdorff
abelian group. -/
theorem characters_separate [LocallyCompactSpace G] [T2Space G] (g : G) (hg : g ≠ 1) :
    ∃ χ : ContinuousMonoidHom G Circle, χ g ≠ 1 := by
  let : MeasurableSpace G := borel G
  have : BorelSpace G := ⟨rfl⟩
  let μ : Measure G := Measure.haar
  obtain ⟨v, hv⟩ := moved μ g hg
  exact character_of_unitary μ (translation μ)
    (fun w => continuous_translate μ ENNReal.ofNat_ne_top w)
    (fun x w => (Lp.compMeasurePreservingₗᵢ ℂ _
      (measurePreserving_mul_left μ x⁻¹)).norm_map w)
    (translation_star μ) g v hv

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_012
