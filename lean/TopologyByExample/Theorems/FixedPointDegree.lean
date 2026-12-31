/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointRadial
public import TopologyByExample.Theorems.LefschetzSphere
public import TopologyByExample.Theorems.MayerVietorisNaturality
import Mathlib.Analysis.Convex.Contractible

/-!
# Recovering the degree of the direction map

The compactified radial map carries a pair of contractible open sets into
the complements of the poles. Naturality of the Mayer–Vietoris boundary
determines the action on the homology of the intersection. The original
sphere map factors through the map of intersections by radial projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric CategoryTheory Topology
open scoped OnePoint

namespace TopologyByExample.FixedPointIndex

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]
  [ProperSpace E]

private abbrev inner (E : Type) [NormedAddCommGroup E] : Set (OnePoint E) :=
  ((↑) : E → OnePoint E) '' ball 0 2

private abbrev punctured (E : Type) [Zero E] : Set (OnePoint E) :=
  {(↑(0 : E) : OnePoint E)}ᶜ

private abbrev finitePart (E : Type) : Set (OnePoint E) :=
  {∞}ᶜ

omit [NormedSpace ℝ E] [Nontrivial E] [ProperSpace E] in
private theorem sphere_subset :
    MapsTo ((↑) : E → OnePoint E) (sphere (0 : E) 1) (inner E ∩ punctured E) := by
  intro u hu
  rw [mem_sphere_zero_iff_norm] at hu
  refine ⟨⟨u, ?_, rfl⟩, fun h ↦ (norm_ne_zero_iff.mp (hu.trans_ne one_ne_zero))
    (OnePoint.coe_injective h)⟩
  rw [mem_ball, dist_zero_right, hu]
  norm_num

private def includeSphere : C(sphere (0 : E) 1, ↥(inner E ∩ punctured E)) :=
  mvRestriction ⟨(↑), OnePoint.continuous_coe⟩ sphere_subset

private def finiteValue (y : ↥(finitePart E ∩ punctured E)) : E := y.val.elim 0 id

omit [NormedSpace ℝ E] [Nontrivial E] [ProperSpace E] in
private theorem coe_finiteValue (y : ↥(finitePart E ∩ punctured E)) :
    (↑(finiteValue y) : OnePoint E) = y.val := by
  rcases y with ⟨y, hy⟩
  cases y with
  | infty => exact (hy.1 rfl).elim
  | coe => rfl

private def projectSphere : C(↥(finitePart E ∩ punctured E), sphere (0 : E) 1) where
  toFun y := direction (finiteValue y)
  continuous_toFun := by
    have hc : Continuous (finiteValue (E := E)) := by
      apply OnePoint.isOpenEmbedding_coe.isInducing.continuous_iff.mpr
      rw [show ((↑) : E → OnePoint E) ∘ finiteValue = Subtype.val from funext coe_finiteValue]
      exact continuous_subtypeVal
    refine continuous_iff_continuousAt.mpr fun y ↦ (continuousAt_direction ?_).comp hc.continuousAt
    intro h
    exact y.property.2 ((coe_finiteValue y).symm.trans (congrArg _ h))

private theorem factor (φ : C(sphere (0 : E) 1, sphere (0 : E) 1)) :
    φ = projectSphere.comp ((mvRestriction (model φ)
      ((model_ball φ).inter_inter (model_punctured φ))).comp includeSphere) := by
  ext u
  let y := mvRestriction (model φ)
    ((model_ball φ).inter_inter (model_punctured φ)) (includeSphere u)
  have he : finiteValue y = (2 : ℝ) • (φ u).val := by
    apply OnePoint.coe_injective
    rw [coe_finiteValue]
    change model φ ↑u.val = _
    rw [model_small φ (mem_sphere_zero_iff_norm.mp u.property).le, expand_unit]
  change (φ u).val = (direction (finiteValue y)).val
  rw [he, direction_val (smul_ne_zero two_ne_zero
    (norm_ne_zero_iff.mp ((mem_sphere_zero_iff_norm.mp (φ u).property).trans_ne one_ne_zero))),
    NormedSpace.normalize_smul_of_pos (by norm_num : (0 : ℝ) < 2),
    NormedSpace.normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp (φ u).property)]

private theorem restricted_zero {X : Type} [TopologicalSpace X]
    {U V S T : Set X} (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = univ)
    [ContractibleSpace U] [ContractibleSpace V]
    (hS : IsOpen S) (hT : IsOpen T) (hd : S ∪ T = univ)
    (p : C(X, X)) (h₁ : MapsTo p U S) (h₂ : MapsTo p V T)
    {n : ℕ} (hn : 1 ≤ n) (hp : singularHomologyMap ℚ p (n + 1) = 0) :
    singularHomologyMap ℚ (mvRestriction p (h₁.inter_inter h₂)) n = 0 := by
  apply ModuleCat.hom_ext
  refine LinearMap.ext fun x ↦ ?_
  obtain ⟨z, rfl⟩ := (mayerVietorisIsoOfContractibleCover ℚ hU hV hc hn).surjective x
  have h := mayerVietorisBoundary_naturality ℚ hU hV hc hS hT hd p h₁ h₂ n z
  rw [hp] at h
  exact h.trans (map_zero (mayerVietorisBoundary ℚ hS hT hd n))

/-- Degree zero of the compactified radial model implies degree zero of the
original map on the sphere. -/
theorem direction_degree_zero {n : ℕ} (hn : 1 ≤ n)
    (φ : C(sphere (0 : Fin (n + 1) → ℝ) 1, sphere (0 : Fin (n + 1) → ℝ) 1))
    (h : singularHomologyMap ℚ (model φ) (n + 1) = 0) :
    singularHomologyMap ℚ φ n = 0 := by
  let F := Fin (n + 1) → ℝ
  have hU : IsOpen (inner F) := OnePoint.isOpen_image_coe.mpr isOpen_ball
  have hV : IsOpen (punctured F) := isClosed_singleton.isOpen_compl
  have hS : IsOpen (finitePart F) := isClosed_singleton.isOpen_compl
  have hc : inner F ∪ punctured F = univ := by
    apply eq_univ_of_forall
    intro y
    by_cases hy : y = ↑(0 : F)
    · exact Or.inl ⟨0, mem_ball_self (by norm_num), hy.symm⟩
    exact Or.inr hy
  have hd : finitePart F ∪ punctured F = univ := by
    apply eq_univ_of_forall
    intro y
    by_cases hy : y = ↑(0 : F)
    · exact Or.inl (hy ▸ OnePoint.coe_ne_infty (0 : F))
    exact Or.inr hy
  have : ContractibleSpace (ball (0 : F) 2) :=
    (convex_ball _ _).contractibleSpace ⟨0, mem_ball_self (by norm_num)⟩
  have : ContractibleSpace (inner F) :=
    (OnePoint.isOpenEmbedding_coe.isEmbedding.homeomorphImage
      (ball (0 : F) 2)).symm.contractibleSpace
  have : ContractibleSpace (punctured F) := Lefschetz.compactifiedChart_punctured _ _
  have hz := restricted_zero hU hV hc hS hV hd (model φ) (model_ball φ) (model_punctured φ) hn h
  rw [factor φ, singularHomologyMap_comp, singularHomologyMap_comp, hz,
    Limits.comp_zero, Limits.zero_comp]

end TopologyByExample.FixedPointIndex
