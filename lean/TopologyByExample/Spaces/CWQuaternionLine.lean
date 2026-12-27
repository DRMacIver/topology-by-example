/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormedProjectiveCell
public import Mathlib.Topology.Compactification.OnePoint.Sphere

/-!
# Projective lines as spheres

A projective line over a finite dimensional normed division algebra is
the one-point compactification of its affine chart. In particular, the
quaternionic projective line is a four-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Projectivization
open scoped LinearAlgebra.Projectivization Quaternion

namespace TopologyByExample.NormedProjective

variable (K : Type) [NormedDivisionRing K]

theorem one_at_infinity : ∃ p, hyperplane K K = {p} := by
  refine ⟨mk K (0, 1) (fun h ↦ one_ne_zero (congrArg Prod.snd h)), ?_⟩
  ext p
  induction p using Projectivization.ind with
  | h v h =>
    rcases v with ⟨x, y⟩
    rw [mem_hyperplane, mem_singleton_iff, mk_eq_mk_iff']
    constructor
    · rintro rfl
      exact ⟨y, Prod.ext (smul_zero _) (mul_one _)⟩
    · rintro ⟨c, hc⟩
      exact (congrArg Prod.fst hc).symm.trans (smul_zero _)

variable [NormedAlgebra ℝ K] [FiniteDimensional ℝ K]

/-- Real coordinates on the division algebra. -/
def coordinates {d : ℕ} (hd : Module.finrank ℝ K = d) : (Fin d → ℝ) ≃ₗ[ℝ] K :=
  (FiniteDimensional.nonempty_linearEquiv_of_finrank_eq (by simp [hd])).some

attribute [local instance] t2 compact

/-- A projective line is a sphere of the same real dimension as its affine chart. -/
def lineSphere {d : ℕ} (hd : Module.finrank ℝ K = d) : ℙ K (K × K) ≃ₜ EuclSphere d := by
  let a := attach K (coordinates K hd)
  let e := Homeomorph.unitBall.trans a.eBall
  let f : (Fin d → ℝ) → ℙ K (K × K) := Subtype.val ∘ e
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp e.isEmbedding
  let p := (one_at_infinity K).choose
  have hp : hyperplane K K = {p} := (one_at_infinity K).choose_spec
  have hr : range f = {p}ᶜ := by
    rw [show f = Subtype.val ∘ e from rfl, range_comp, e.surjective.range_eq, image_univ,
      Subtype.range_val, hp]
  exact (OnePoint.equivOfIsEmbeddingOfRangeEq p f hf hr).symm.trans
    (onePointEquivSphereOfFinrankEq (by simp))

end TopologyByExample.NormedProjective

namespace TopologyByExample.QuaternionPlane

open NormedProjective CWComplexes

/-- The quaternionic projective plane, with the quotient topology on left lines. -/
abbrev Plane := ℙ ℍ (ℍ × ℍ × ℍ)

/-- The line at infinity in the quaternionic projective plane. -/
abbrev A : Set Plane := hyperplane ℍ (ℍ × ℍ)

/-- The quaternionic projective line is a four-sphere. -/
def line : A ≃ₜ EuclSphere 4 :=
  (hyperplaneEquiv ℍ (V := ℍ × ℍ)).symm.trans (lineSphere ℍ Quaternion.finrank_eq_four)

/-- Real coordinates on the quaternionic affine plane. -/
def coordinates : (Fin 8 → ℝ) ≃ₗ[ℝ] ℍ × ℍ :=
  (FiniteDimensional.nonempty_linearEquiv_of_finrank_eq (by
    simp [Module.finrank_prod, Quaternion.finrank_eq_four])).some

/-- The eight-cell of the quaternionic projective plane. -/
def a : CellAttach Plane A 8 := attach ℍ coordinates

theorem plane_t2 : T2Space Plane := t2 _ _

theorem plane_compact : CompactSpace Plane := compact _ _

theorem plane_homogeneous : HomogeneousSpace Plane := homogeneous _ _

end TopologyByExample.QuaternionPlane
