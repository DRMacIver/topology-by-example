/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HalfSpace.Cylinder
public import TopologyByExample.Theorems.Banach.HalfSpace.Polar
public import TopologyByExample.Theorems.Banach.HalfSpace.PuncturedBall
public import TopologyByExample.Theorems.Banach.HalfSpace.SphereExtension
import TopologyByExample.Theorems.Banach.Sequence.C0
import TopologyByExample.Theorems.Banach.Sequence.Separable
import TopologyByExample.Theorems.Banach.Sphere
import TopologyByExample.Theorems.Banach.Powers

/-!
# Closed balls as half-spaces, preserving the boundary

The c₀ coordinate deletion and polar coordinates give the half-space
model of the pair consisting of the closed ball and its sphere. The
model transfers to separable infinite-dimensional Banach spaces via
homeomorphisms of spheres, then passes to products with arbitrary normed
spaces by straightening the half-cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Metric Topology TopologicalSpace
open scoped ZeroAtInfty NNReal lp ENNReal

namespace TopologyByExample.Banach

/-- A homeomorphism of pairs between the closed unit ball with its sphere
and the closed half-space with its boundary hyperplane exists. -/
def HasBallHalfSpace (E : Type*) [NormedAddCommGroup E] : Prop :=
  ∃ e : ↥(closedBall (0 : E) 1) ≃ₜ E × ℝ≥0, ∀ x, (e x).2 = 0 ↔ ‖x.val‖ = 1

namespace HasBallHalfSpace

variable {E F : Type*} [NormedAddCommGroup E] [NormedAddCommGroup F]

/-- The half-space property transfers by homeomorphisms preserving all norms. -/
theorem of_normPreserving (e : E ≃ₜ F) (hn : ∀ x, ‖e x‖ = ‖x‖) (h : HasBallHalfSpace F) :
    HasBallHalfSpace E := by
  obtain ⟨a, ha⟩ := h
  let b := closedBallOfNorm e hn 1
  refine ⟨(b.trans a).trans (e.symm.prodCongr (Homeomorph.refl _)), fun x ↦ ?_⟩
  exact (ha (b x)).trans (by change ‖e x.val‖ = 1 ↔ _; rw [hn])

/-- Split a closed ball with the maximum norm into the product of its two factors. -/
def ballProd : ↥(closedBall (0 : E × F) 1) ≃ₜ
    ↥(closedBall (0 : E) 1) × ↥(closedBall (0 : F) 1) where
  toFun x :=
    have h : max ‖x.val.1‖ ‖x.val.2‖ ≤ 1 := mem_closedBall_zero_iff.mp x.property
    (⟨x.val.1, mem_closedBall_zero_iff.mpr (le_of_max_le_left h)⟩,
      ⟨x.val.2, mem_closedBall_zero_iff.mpr (le_of_max_le_right h)⟩)
  invFun p :=
    ⟨(p.1.val, p.2.val), mem_closedBall_zero_iff.mpr
      (max_le (mem_closedBall_zero_iff.mp p.1.property) (mem_closedBall_zero_iff.mp p.2.property))⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.fst.subtype_mk _).prodMk
    (continuous_subtypeVal.snd.subtype_mk _)
  continuous_invFun := ((continuous_subtypeVal.comp continuous_fst).prodMk
    (continuous_subtypeVal.comp continuous_snd)).subtype_mk _

/-- The half-space model is stable under a product with any real normed space. -/
theorem prod [NormedSpace ℝ F] (h : HasBallHalfSpace E) : HasBallHalfSpace (E × F) := by
  obtain ⟨a, ha⟩ := h
  let b := ballProd (E := E) (F := F)
  let d := ((b.trans (a.prodCongr (Homeomorph.refl _))).trans (Homeomorph.prodAssoc _ _ _)).trans
    ((Homeomorph.refl E).prodCongr HalfCylinder.straighten)
  refine ⟨d.trans (Homeomorph.prodAssoc _ _ _).symm, fun x ↦ ?_⟩
  refine (HalfCylinder.straighten_snd_eq_zero_iff ((a (b x).1).2, (b x).2)).trans ?_
  change ((a (b x).1).2 = 0 ∨ ‖x.val.2‖ = 1) ↔ _
  rw [ha]
  change (‖x.val.1‖ = 1 ∨ ‖x.val.2‖ = 1) ↔ max ‖x.val.1‖ ‖x.val.2‖ = 1
  have hle : max ‖x.val.1‖ ‖x.val.2‖ ≤ 1 := mem_closedBall_zero_iff.mp x.property
  refine ⟨fun h' ↦ le_antisymm hle (h'.elim
    (fun he ↦ he.ge.trans (le_max_left _ _)) (fun he ↦ he.ge.trans (le_max_right _ _))),
    fun he ↦ ?_⟩
  exact (max_choice _ _).imp (fun h' ↦ h'.symm.trans he) (fun h' ↦ h'.symm.trans he)

/-- The sphere of c₀ has the topology of the countable power of the real line. -/
theorem c0Sphere :
    Nonempty (↥(sphere (0 : C₀(ℕ, ℝ)) 1) ≃ₜ (ℕ → ℝ)) := by
  have := separableSpace_lp (E := fun _ : ℕ ↦ ℝ) ENNReal.one_ne_top
  let a : sphere (0 : ℓ¹(ℕ, ℝ)) 1 ≃ₜ sphere (0 : C₀(ℕ, ℝ)) 1 :=
    lpC0Sphere ENNReal.one_ne_top 1
  exact ⟨a.symm.trans (unitSphere_homeomorph_realPower infiniteDimensional_lp).some⟩

/-- The half-space model for the classical space of null sequences. -/
theorem c0 : HasBallHalfSpace C₀(ℕ, ℝ) := by
  obtain ⟨a, ha⟩ := Puncture.exists_closedBall_homeomorph
  have := separableSpace_lp (E := fun _ : ℕ ↦ ℝ) ENNReal.one_ne_top
  let b := (c0Sphere.some.trans
    (homeomorph_realPower (E := ℓ¹(ℕ, ℝ)) infiniteDimensional_lp).some.symm).trans
      (lpC0 ENNReal.one_ne_top)
  exact ⟨(a.trans PuncturedUnitBall.polar).trans (b.prodCongr (Homeomorph.refl _)),
    fun x ↦ (PuncturedUnitBall.polar_snd_eq_zero_iff (a x)).trans (ha x)⟩

/-- The half-space model for all separable infinite-dimensional Banach spaces. -/
theorem of_separable [NormedSpace ℝ E] [CompleteSpace E] [SeparableSpace E]
    (hi : ¬ FiniteDimensional ℝ E) : HasBallHalfSpace E := by
  let e := (unitSphere_homeomorph_realPower hi).some.trans c0Sphere.some.symm
  exact of_normPreserving (homeomorphOfSphere e) (norm_homeomorphOfSphere e) c0

end HasBallHalfSpace

end TopologyByExample.Banach
