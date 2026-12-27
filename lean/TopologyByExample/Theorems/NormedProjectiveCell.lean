/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormedProjectiveSpace
public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph

/-!
# A characteristic disk for an affine chart

In projective space on the sum of a copy of the division ring and a
finite dimensional space, the lines contained in the second summand form
a closed hyperplane. The affine chart complementary to it is one cell.
We give an explicit map from the closed disk extending its parametrization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Projectivization
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.NormedProjective

open CWComplexes CWConnectedSum

variable (K V : Type) [NormedDivisionRing K] [NormedAddCommGroup V] [Module K V]

/-- The inclusion of the projective hyperplane. -/
def incl : ℙ K V → ℙ K (K × V) :=
  Projectivization.map (LinearMap.inr K K V) LinearMap.inr_injective

theorem incl_injective : Function.Injective (incl K V) :=
  Projectivization.map_injective _ _

theorem incl_continuous : Continuous (incl K V) :=
  Projectivization.continuous_map _ (continuous_const.prodMk continuous_id)

/-- The hyperplane where the leading coordinate vanishes. -/
def hyperplane : Set (ℙ K (K × V)) := range (incl K V)

theorem mem_hyperplane (a : K) (b : V) (h : (a, b) ≠ 0) :
    mk K (a, b) h ∈ hyperplane K V ↔ a = 0 := by
  constructor
  · rintro ⟨p, hp⟩
    induction p using Projectivization.ind with
    | h v hv =>
      obtain ⟨c, hc⟩ := (mk_eq_mk_iff' K _ _ _ _).mp hp.symm
      exact (congrArg Prod.fst hc).symm.trans (smul_zero c)
  · rintro rfl
    have hb : b ≠ 0 := by rintro rfl; exact h rfl
    exact ⟨mk K b hb, rfl⟩

/-- The affine chart with first coordinate one. -/
def affine (v : V) : ℙ K (K × V) :=
  mk K (1, v) (fun h ↦ one_ne_zero (congrArg Prod.fst h))

theorem affine_inj : Function.Injective (affine K V) := by
  intro v w h
  obtain ⟨c, hc⟩ := (mk_eq_mk_iff' K _ _ _ _).mp h
  have hc' : c * 1 = (1 : K) := congrArg Prod.fst hc
  rw [mul_one] at hc'
  rw [hc', one_smul] at hc
  exact congrArg Prod.snd hc.symm

theorem affine_eq (a : K) (b : V) (ha : a ≠ 0) (h : (a, b) ≠ 0) :
    affine K V (a⁻¹ • b) = mk K (a, b) h :=
  (mk_eq_mk_iff' K _ _ _ _).mpr ⟨a⁻¹, Prod.ext (inv_mul_cancel₀ ha) rfl⟩

theorem affine_bij : BijOn (affine K V) univ (hyperplane K V)ᶜ := by
  refine ⟨fun v _ ↦ mt (mem_hyperplane K V 1 v _).mp one_ne_zero, (affine_inj K V).injOn, ?_⟩
  intro p hp
  induction p using Projectivization.ind with
  | h v h =>
    exact ⟨v.1⁻¹ • v.2, trivial, affine_eq K V _ _ (mt (mem_hyperplane K V _ _ h).mpr hp) h⟩

variable [NormedAlgebra ℝ K] [NormedSpace ℝ V]
  {d : ℕ} (T : (Fin d → ℝ) ≃ₗ[ℝ] V)

variable {V}

omit [Module K V] in
theorem vector_ne (v : Fin d → ℝ) :
    (algebraMap ℝ K (Real.sqrt (1 - ‖v‖ ^ 2)), T v) ≠ 0 := by
  intro h
  have hz : T v = 0 := congrArg Prod.snd h
  have hv := T.map_eq_zero_iff.mp hz
  subst v
  simpa using congrArg Prod.fst h

/-- Projective coordinates extending the affine parametrization of the open disk. -/
def cellMap (v : Fin d → ℝ) : ℙ K (K × V) :=
  mk K _ (vector_ne K T v)

theorem cellMap_continuous : Continuous (cellMap K T) := by
  refine Projectivization.continuous_mk (Continuous.prodMk ?_ ?_) _
  · exact (continuous_algebraMap ℝ K).comp
      ((continuous_const.sub (continuous_norm.pow 2)).sqrt)
  · exact T.toLinearMap.continuous_of_finiteDimensional

theorem cellMap_boundary : MapsTo (cellMap K T) (sphere 0 1) (hyperplane K V) := by
  intro v hv
  exact (mem_hyperplane K V _ _ _).mpr (by simp [mem_sphere_zero_iff_norm.mp hv])

variable [IsScalarTower ℝ K V]

theorem cellMap_affine (v : ball (0 : Fin d → ℝ) 1) :
    cellMap K T v.val = affine K V (T (Homeomorph.unitBall.symm v)) := by
  have hs : 0 < 1 - ‖v.val‖ ^ 2 :=
    by nlinarith [norm_nonneg v.val, mem_ball_zero_iff.mp v.property]
  have hn := (Real.sqrt_pos.mpr hs).ne'
  change _ = affine K V (T ((Real.sqrt (1 - ‖v.val‖ ^ 2))⁻¹ • v.val))
  rw [map_smul, ← real_smul K V, map_inv₀]
  exact (affine_eq K V _ _ ((map_ne_zero (algebraMap ℝ K)).mpr hn) _).symm

theorem cellMap_bij : BijOn (cellMap K T) (ball 0 1) (hyperplane K V)ᶜ := by
  let e := (Homeomorph.unitBall (E := Fin d → ℝ)).symm.toEquiv.trans T.toEquiv
  have he (x : ball (0 : Fin d → ℝ) 1) : cellMap K T x.val = affine K V (e x) :=
    cellMap_affine K T x
  refine ⟨fun v hv ↦ ?_, ?_, ?_⟩
  · rw [he ⟨v, hv⟩]
    exact (affine_bij K V).mapsTo trivial
  · intro v hv w hw h
    rw [he ⟨v, hv⟩, he ⟨w, hw⟩] at h
    exact congrArg Subtype.val (e.injective (affine_inj K V h))
  · intro x hx
    obtain ⟨v, _, rfl⟩ := (affine_bij K V).surjOn hx
    exact ⟨_, (e.symm v).property, (he _).trans (congrArg _ (e.apply_symm_apply _))⟩

variable [ProperSpace K] [ProperSpace V] [NormSMulClass K V]

attribute [local instance] t2 compact

/-- A projective hyperplane has the topology induced from the larger space. -/
def hyperplaneEquiv : ℙ K V ≃ₜ hyperplane K V :=
  ((incl_continuous K V).isClosedEmbedding (incl_injective K V)).isEmbedding.toHomeomorph

/-- Over the real numbers, the dimension of the top cell is that of the
second summand. -/
def attach : CellAttach _ (hyperplane K V) d :=
  attachOfMap (isCompact_range (incl_continuous K V)).isClosed (cellMap K T)
    (cellMap_continuous K T).continuousOn (cellMap_bij K T) (cellMap_boundary K T)

end TopologyByExample.NormedProjective
