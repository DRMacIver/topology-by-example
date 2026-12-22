/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWOctBase
public import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.MetricSpace.IsometricSMul
public import Mathlib.GroupTheory.GroupAction.Defs

/-!
# Octonion automorphisms and the stabilizers of two imaginary units

Use pointwise convergence on the group of orthogonal automorphisms.
The isometry condition gives joint continuity of evaluation and hence
continuity of the group operations. Restricting these isometries to
successive orthogonal complements gives actions on two spheres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped InnerProductSpace
open Submodule Metric Filter Topology

namespace TopologyByExample.CWGTwo

open CWOct

/-- The orthogonal automorphisms of the octonions. -/
def aut : Subgroup (O ≃ₗᵢ[ℝ] O) where
  carrier := {u | u e = e ∧ ∀ x y, u (mul x y) = mul (u x) (u y)}
  one_mem' := ⟨rfl, fun _ _ ↦ rfl⟩
  mul_mem' := by
    rintro u v ⟨hu, hu'⟩ ⟨hv, hv'⟩
    change u (v e) = e ∧ ∀ x y, u (v (mul x y)) = mul (u (v x)) (u (v y))
    exact ⟨by rw [hv, hu], fun x y ↦ by rw [hv', hu']⟩
  inv_mem' := by
    rintro u ⟨hu, hu'⟩
    change u.symm e = e ∧ ∀ x y, u.symm (mul x y) = mul (u.symm x) (u.symm y)
    constructor
    · apply u.injective
      rw [u.apply_symm_apply, hu]
    · intro x y
      apply u.injective
      rw [u.apply_symm_apply, hu', u.apply_symm_apply, u.apply_symm_apply]

/-- The compact form of G₂. -/
abbrev G : Type := ↥aut

theorem map_e (u : G) : u.val e = e := u.property.1

theorem map_mul (u : G) (x y : O) : u.val (mul x y) = mul (u.val x) (u.val y) :=
  u.property.2 x y

instance : TopologicalSpace G :=
  TopologicalSpace.induced (fun (u : G) (x : O) ↦ u.val x) inferInstance

instance : T2Space G := by
  apply Topology.IsEmbedding.t2Space (f := fun (u : G) (x : O) ↦ u.val x)
  exact ⟨⟨rfl⟩, fun _ _ h ↦ Subtype.ext (LinearIsometryEquiv.ext (congrFun h))⟩

theorem continuous_G_iff {X : Type*} [TopologicalSpace X] {F : X → G} :
    Continuous F ↔ ∀ x : O, Continuous (fun t ↦ (F t).val x) :=
  continuous_induced_rng.trans continuous_pi_iff

theorem continuous_eval (x : O) : Continuous (fun u : G ↦ u.val x) :=
  continuous_G_iff.mp continuous_id x

theorem continuous_apply : Continuous (fun p : G × O ↦ p.1.val p.2) := by
  refine continuous_iff_continuousAt.mpr fun p ↦ tendsto_iff_dist_tendsto_zero.mpr ?_
  have h₁ : Tendsto (fun q : G × O ↦ dist q.2 p.2) (𝓝 p) (𝓝 0) :=
    tendsto_iff_dist_tendsto_zero.mp continuous_snd.continuousAt
  have h₂ : Tendsto (fun q : G × O ↦ dist (q.1.val p.2) (p.1.val p.2)) (𝓝 p) (𝓝 0) :=
    tendsto_iff_dist_tendsto_zero.mp ((continuous_eval p.2).comp continuous_fst).continuousAt
  have h := h₁.add h₂
  rw [add_zero] at h
  refine squeeze_zero (fun _ ↦ dist_nonneg) (fun q ↦ ?_) h
  exact (dist_triangle _ (q.1.val p.2) _).trans_eq
    (congrArg (· + dist (q.1.val p.2) (p.1.val p.2)) (q.1.val.isometry.dist_eq q.2 p.2))

instance : IsTopologicalGroup G where
  continuous_mul := continuous_G_iff.mpr fun x ↦
    continuous_apply.comp (continuous_fst.prodMk ((continuous_eval x).comp continuous_snd))
  continuous_inv := by
    refine continuous_G_iff.mpr fun x ↦ continuous_iff_continuousAt.mpr fun v ↦
      tendsto_iff_dist_tendsto_zero.mpr ?_
    have h := tendsto_iff_dist_tendsto_zero.mp ((continuous_eval (v.val.symm x)).continuousAt
      (x := v))
    simp only [v.val.apply_symm_apply] at h
    exact h.congr' (Eventually.of_forall fun u ↦ by
      change dist (u.val (v.val.symm x)) x = dist (u.val.symm x) (v.val.symm x)
      rw [← u.val.isometry.dist_eq (u.val.symm x) (v.val.symm x),
        u.val.apply_symm_apply, dist_comm])

/-- First distinguished imaginary unit. -/
abbrev e1 := refI

/-- Second distinguished imaginary unit. -/
abbrev e2 := refJ

/-- Third distinguished imaginary unit. -/
abbrev e3 := refK

/-- The imaginary octonions. -/
abbrev V6 : Submodule ℝ O := (ℝ ∙ e)ᗮ

/-- The imaginary octonions perpendicular to the first unit. -/
abbrev V5 : Submodule ℝ O := V6 ⊓ (ℝ ∙ e1)ᗮ

/-- The six-sphere of unit imaginary octonions. -/
abbrev S6 := Metric.sphere (0 : V6) 1

/-- The five-sphere of unit imaginary octonions orthogonal to the first unit. -/
abbrev S5 := Metric.sphere (0 : V5) 1

theorem e1_mem : e1 ∈ V6 := mem_orthogonal_singleton_iff_inner_right.mpr refFrame.ei

theorem e2_mem : e2 ∈ V5 :=
  ⟨mem_orthogonal_singleton_iff_inner_right.mpr refFrame.ej,
    mem_orthogonal_singleton_iff_inner_right.mpr refFrame.ij⟩

theorem finrank_V6 : Module.finrank ℝ V6 = 7 := by
  apply finrank_add_finrank_orthogonal'
  rw [finrank_span_singleton (ne_zero_of_norm_ne_zero (by rw [norm_e]; exact one_ne_zero)),
    CWOct.finrank]

theorem finrank_inter {V : Submodule ℝ O} {x : O} {n : ℕ}
    (hx : x ∈ V) (hn : ‖x‖ = 1) (hd : Module.finrank ℝ V = n + 1) :
    Module.finrank ℝ ↥(V ⊓ (ℝ ∙ x)ᗮ : Submodule ℝ O) = n := by
  rw [inf_comm]
  apply finrank_add_inf_finrank_orthogonal' ((span_singleton_le_iff_mem x V).mpr hx)
  rw [finrank_span_singleton (ne_zero_of_norm_ne_zero (by rw [hn]; exact one_ne_zero)),
    hd, add_comm]

theorem finrank_V5 : Module.finrank ℝ V5 = 6 :=
  finrank_inter e1_mem refFrame.ni finrank_V6

/-- The reference point of the six-sphere. -/
def p6 : S6 := ⟨⟨e1, e1_mem⟩, mem_sphere_zero_iff_norm.mpr refFrame.ni⟩

/-- The reference point of the five-sphere. -/
def p5 : S5 := ⟨⟨e2, e2_mem⟩, mem_sphere_zero_iff_norm.mpr refFrame.nj⟩

/-- Restrict an orthogonal transformation to an invariant subspace. -/
def restrict (V : Submodule ℝ O) (u : O ≃ₗᵢ[ℝ] O)
    (hu : ∀ x, u x ∈ V ↔ x ∈ V) : V ≃ₗᵢ[ℝ] V where
  toFun x := ⟨u x.val, (hu x.val).mpr x.property⟩
  invFun y := ⟨u.symm y.val, (hu _).mp (by rw [u.apply_symm_apply]; exact y.property)⟩
  left_inv x := Subtype.ext (u.symm_apply_apply x.val)
  right_inv y := Subtype.ext (u.apply_symm_apply y.val)
  map_add' x y := Subtype.ext (map_add u x.val y.val)
  map_smul' a x := Subtype.ext (map_smul u a x.val)
  norm_map' x := u.norm_map x.val

theorem map_perp (u : G) {v : O} (hv : u.val v = v) (x : O) :
    u.val x ∈ (ℝ ∙ v)ᗮ ↔ x ∈ (ℝ ∙ v)ᗮ := by
  have h := u.val.inner_map_map v x
  rw [hv] at h
  rw [mem_orthogonal_singleton_iff_inner_right, h, mem_orthogonal_singleton_iff_inner_right]

/-- Restriction to the imaginary octonions. -/
def act6 (u : G) : V6 ≃ₗᵢ[ℝ] V6 := restrict V6 u.val (map_perp u (map_e u))

instance : MulAction G S6 where
  smul u x := ⟨act6 u x.val, mem_sphere_zero_iff_norm.mpr
    ((act6 u).norm_map x.val |>.trans (mem_sphere_zero_iff_norm.mp x.property))⟩
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

theorem smul6 (u : G) (x : S6) : (u • x).val = act6 u x.val := rfl

instance : IsIsometricSMul G S6 := ⟨fun u x y ↦ (act6 u).isometry x.val y.val⟩

instance : ContinuousSMul G S6 where
  continuous_smul := by
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    exact continuous_apply.comp (continuous_fst.prodMk
      (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)))

/-- The stabilizer of the first unit in G₂. -/
abbrev H : Subgroup G := MulAction.stabilizer G p6

theorem map_e1 (u : H) : u.val.val e1 = e1 :=
  congrArg (fun x : S6 ↦ x.val.val) (show u.val • p6 = p6 from u.property)

/-- Restriction of the first stabilizer to the orthogonal complement of the first unit. -/
def act5 (u : H) : V5 ≃ₗᵢ[ℝ] V5 :=
  restrict V5 u.val.val fun x ↦
    and_congr (map_perp u.val (map_e u.val) x) (map_perp u.val (map_e1 u) x)

instance : MulAction H S5 where
  smul u x := ⟨act5 u x.val, mem_sphere_zero_iff_norm.mpr
    ((act5 u).norm_map x.val |>.trans (mem_sphere_zero_iff_norm.mp x.property))⟩
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

theorem smul5 (u : H) (x : S5) : (u • x).val = act5 u x.val := rfl

instance : IsIsometricSMul H S5 := ⟨fun u x y ↦ (act5 u).isometry x.val y.val⟩

instance : ContinuousSMul H S5 where
  continuous_smul := by
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    exact continuous_apply.comp ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)))

/-- The common stabilizer of the first and second units. -/
abbrev K : Subgroup H := MulAction.stabilizer H p5

theorem map_e2 (u : K) : u.val.val.val e2 = e2 :=
  congrArg (fun x : S5 ↦ x.val.val) (show u.val • p5 = p5 from u.property)

end TopologyByExample.CWGTwo
