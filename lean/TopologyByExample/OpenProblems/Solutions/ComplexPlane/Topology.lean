/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.Basic
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.Topology.Compactification.OnePoint.Sphere
public import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
public import Mathlib.Analysis.Normed.Module.Connected
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Topology of the complex projective plane and its line

The projective quotient is Hausdorff because proportionality is a closed relation,
and compact because each line meets the unit sphere. Invertible linear maps act
transitively on the plane. An affine chart identifies the projective line with
the one-point compactification of the complex numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Topology Set Metric
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.ComplexPlane

private theorem proj_t2 (n : ℕ) : T2Space (ℙ ℂ (Fin n → ℂ)) := by
  let P := {v : Fin n → ℂ // v ≠ 0}
  have hq := Projectivization.isOpenQuotientMap_mk' (K := ℂ) (V := Fin n → ℂ)
  have h := (hq.prodMap hq).isQuotientMap
  rw [t2_iff_isClosed_diagonal, ← isOpen_compl_iff, ← h.isOpen_preimage,
    preimage_compl, isOpen_compl_iff]
  have he : (Prod.map (Projectivization.mk' ℂ) (Projectivization.mk' ℂ)) ⁻¹'
      diagonal (ℙ ℂ (Fin n → ℂ)) =
      ⋂ i, ⋂ j, {s : P × P | s.1.val i * s.2.val j = s.1.val j * s.2.val i} := by
    dsimp only [P]
    ext s
    simp only [mem_preimage, mem_diagonal_iff, Prod.map_fst, Prod.map_snd, mem_iInter,
      mem_ofPred_eq, Projectivization.mk'_eq_mk, Projectivization.mk_eq_mk_iff']
    constructor
    · rintro ⟨a, ha⟩ i j
      rw [← ha]
      simp only [Pi.smul_apply, smul_eq_mul]
      ring
    · intro hs
      obtain ⟨j, hj⟩ := Function.ne_iff.mp s.2.property
      change s.2.val j ≠ 0 at hj
      refine ⟨s.1.val j / s.2.val j, ?_⟩
      funext i
      rw [Pi.smul_apply, smul_eq_mul, div_mul_eq_mul_div, div_eq_iff hj]
      exact (hs i j).symm
  rw [he]
  dsimp only [P]
  have hc (i j : Fin n) : Continuous (fun s : P × P ↦ s.1.val i * s.2.val j) :=
    ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_fst)).mul
      ((continuous_apply j).comp (continuous_subtypeVal.comp continuous_snd))
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_eq (hc i j) (hc j i)

private theorem proj_compact (n : ℕ) : CompactSpace (ℙ ℂ (Fin n → ℂ)) := by
  let S := sphere (0 : Fin n → ℂ) 1
  have hne (v : S) : v.val ≠ 0 := ne_zero_of_mem_unit_sphere v
  let f (v : S) := Projectivization.mk ℂ v.val (hne v)
  have hf : Continuous f := Projectivization.continuous_mk continuous_subtypeVal hne
  have hs : Function.Surjective f := by
    intro p
    induction p using Projectivization.ind with
    | h v hv =>
      have hn : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr hv
      refine ⟨⟨(‖v‖ : ℂ)⁻¹ • v, ?_⟩, ?_⟩
      · rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, Complex.norm_real, norm_norm,
          inv_mul_cancel₀ hn]
      · exact (Projectivization.mk_eq_mk_iff' ℂ _ v _ hv).mpr ⟨(‖v‖ : ℂ)⁻¹, rfl⟩
  exact hs.compactSpace hf

/-- The complex projective line is compact. -/
theorem line_compact : CompactSpace Line := proj_compact 2

/-- The complex projective plane is Hausdorff. -/
theorem plane_t2 : T2Space Plane := proj_t2 3

/-- The complex projective plane is compact. -/
theorem plane_compact : CompactSpace Plane := proj_compact 3

/-- The punctured vector space is path connected, hence so is the projective plane. -/
theorem plane_path : PathConnectedSpace Plane := by
  have h : 1 < Module.rank ℝ (Fin 3 → ℂ) := by
    rw [← Module.finrank_eq_rank, Module.finrank_pi_fintype]
    norm_num [Complex.finrank_real_complex]
  have : PathConnectedSpace {v : Fin 3 → ℂ // v ≠ 0} :=
    isPathConnected_iff_pathConnectedSpace.mp
      (isPathConnected_compl_singleton_of_one_lt_rank h 0)
  exact Projectivization.isQuotientMap_mk'.surjective.pathConnectedSpace
    Projectivization.continuous_mk'

/-- Projective linear transformations act transitively. -/
theorem plane_homogeneous : HomogeneousSpace Plane := by
  refine ⟨fun x y ↦ ?_⟩
  by_cases h : x = y
  · exact ⟨Homeomorph.refl _, h⟩
  obtain ⟨g, hg, _⟩ := MulAction.is_two_pretransitive_iff.mp
    (Projectivization.linearEquiv_is_two_pretransitive ℂ (Fin 3 → ℂ)) h (Ne.symm h)
  have hcont (f : (Fin 3 → ℂ) ≃ₗ[ℂ] (Fin 3 → ℂ)) :
      Continuous (fun x : Plane ↦ f • x) :=
    Projectivization.continuous_map (f := f.toLinearMap) f.injective
      f.toLinearMap.continuous_of_finiteDimensional
  exact ⟨⟨MulAction.toPerm g, hcont g, hcont g⁻¹⟩, hg⟩

private def affine (z : ℂ) : Line := OnePoint.equivProjectivization ℂ z

private theorem continuous_affine : Continuous affine := by
  have hc : Continuous (fun z : ℂ ↦ (![z, 1] : Fin 2 → ℂ)) := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_id
    · exact continuous_const
  unfold affine
  simp only [OnePoint.equivProjectivization_apply_coe]
  exact Projectivization.continuous_mk hc _

private theorem isOpenMap_affine : IsOpenMap affine := by
  intro U hU
  let q := Projectivization.mk' ℂ (V := Fin 2 → ℂ)
  let a (x : {v : Fin 2 → ℂ // v ≠ 0}) (i : Fin 2) := x.val i
  have hc (i : Fin 2) : Continuous (fun x ↦ a x i) :=
    (continuous_apply i).comp continuous_subtypeVal
  have he : q ⁻¹' (affine '' U) = {x | a x 1 ≠ 0 ∧ (a x 1)⁻¹ * a x 0 ∈ U} := by
    ext x
    simp only [q, affine, a, mem_preimage, mem_image, ← Equiv.eq_symm_apply,
      Projectivization.mk'_eq_mk, OnePoint.equivProjectivization_symm_apply_mk, mem_ofPred_eq]
    split <;> simp_all
  rw [← Projectivization.isQuotientMap_mk'.isOpen_preimage, he, isOpen_iff_mem_nhds]
  rintro x ⟨h₁, h₂⟩
  have hne : ∀ᶠ y in 𝓝 x, a y 1 ≠ 0 := (hc 1).continuousAt.eventually_ne h₁
  have hmem : ∀ᶠ y in 𝓝 x, (a y 1)⁻¹ * a y 0 ∈ U :=
    (((hc 1).continuousAt.inv₀ h₁).mul (hc 0).continuousAt).eventually (hU.mem_nhds h₂)
  exact hne.and hmem

/-- The projective line is the one-point compactification of the affine chart. -/
theorem line_sphere : Nonempty (Line ≃ₜ EuclSphere 2) := by
  let e := OnePoint.equivProjectivization ℂ
  have : T2Space Line := proj_t2 2
  have := line_compact
  have hf : IsEmbedding affine :=
    (IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_affine
      (e.injective.comp OnePoint.coe_injective) isOpenMap_affine).isEmbedding
  have hr : range affine = {e OnePoint.infty}ᶜ := by
    change range (e ∘ OnePoint.some) = _
    have hs : range (OnePoint.some : ℂ → OnePoint ℂ) = {OnePoint.infty}ᶜ := by
      ext p
      cases p <;> simp
    rw [range_comp, hs, e.image_compl, image_singleton]
  exact ⟨(OnePoint.equivOfIsEmbeddingOfRangeEq _ _ hf hr).symm.trans
    (onePointEquivSphereOfFinrankEq (by simp [Complex.finrank_real_complex]))⟩

end TopologyByExample.ComplexPlane
