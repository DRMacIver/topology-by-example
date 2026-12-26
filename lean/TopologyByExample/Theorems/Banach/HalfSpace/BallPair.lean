/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HalfSpace.HalfSpace
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import TopologyByExample.Theorems.Banach.SubspaceExtension
import TopologyByExample.Theorems.Banach.SeparableHull
import TopologyByExample.Theorems.Banach.ClosedBall

/-!
# Balls and spheres in arbitrary infinite-dimensional Banach spaces

The homogeneous splitting over a separable infinite-dimensional
subspace reduces the half-space model to the separable case. It follows
that a Banach space of any infinite dimension is homeomorphic to every
one of its positive-radius spheres and closed balls.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology TopologicalSpace Bornology
open scoped NNReal

namespace TopologyByExample.Banach

/-- Restrict a homeomorphism of pairs to the distinguished subset of the domain
and the zero section of the target. -/
def zeroSectionHomeomorph {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] [Zero Z] {s t : Set X} (e : s ≃ₜ Y × Z) (ht : t ⊆ s)
    (he : ∀ x, (e x).2 = 0 ↔ x.val ∈ t) : t ≃ₜ Y := by
  let f (x : t) : s := ⟨x.val, ht x.property⟩
  have hf : Continuous f := continuous_subtypeVal.subtype_mk _
  have hg (y : Y) : (e.symm (y, 0)).val ∈ t := (he _).mp (by rw [e.apply_symm_apply])
  exact
    { toFun x := (e (f x)).1
      invFun y := ⟨(e.symm (y, 0)).val, hg y⟩
      left_inv x := by
        refine Subtype.ext ?_
        change (e.symm ((e (f x)).1, 0)).val = x.val
        rw [← (he (f x)).mpr x.property, Prod.mk.eta, e.symm_apply_apply]
      right_inv y := by
        change (e (e.symm (y, 0))).1 = y
        rw [e.apply_symm_apply]
      continuous_toFun := (e.continuous.comp hf).fst
      continuous_invFun := (continuous_subtypeVal.comp
        (e.symm.continuous.comp (continuous_id.prodMk continuous_const))).subtype_mk hg }

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Transport the model of the unit ball to a ball of any positive radius. -/
theorem HasBallHalfSpace.of_pos (h : HasBallHalfSpace E) (x : E) {r : ℝ} (hr : 0 < r) :
    ∃ e : ↥(closedBall x r) ≃ₜ E × ℝ≥0, ∀ y, (e y).2 = 0 ↔ y.val ∈ sphere x r := by
  let u : E ≃ₜ E := (Homeomorph.subRight x).trans
    (Homeomorph.smulOfNeZero r⁻¹ (inv_ne_zero hr.ne'))
  have hu (y : E) : ‖u y‖ = r⁻¹ * dist y x := by
    change ‖r⁻¹ • (y - x)‖ = _
    rw [norm_smul, Real.norm_of_nonneg (by positivity), dist_eq_norm]
  have hm (y : E) : y ∈ closedBall x r ↔ u y ∈ closedBall 0 1 := by
    rw [mem_closedBall, mem_closedBall_zero_iff, hu, inv_mul_le_iff₀ hr, mul_one]
  obtain ⟨a, ha⟩ := h
  refine ⟨(u.subtype hm).trans a, fun y ↦ (ha _).trans ?_⟩
  change ‖u y.val‖ = 1 ↔ _
  rw [hu, ← div_eq_inv_mul, div_eq_one_iff_eq hr.ne', mem_sphere]

variable [CompleteSpace E]

/-- The unit ball of any infinite-dimensional real Banach space admits the
half-space model, preserving the boundary. -/
theorem hasBallHalfSpace (hi : ¬ FiniteDimensional ℝ E) : HasBallHalfSpace E := by
  obtain ⟨S, hc, hs, -, hS⟩ :=
    exists_separable_closed_subspace hi (A := ∅) countable_empty.isSeparable
  exact HasBallHalfSpace.of_normPreserving (normPreservingSplit S)
    (norm_normPreservingSplit S) (HasBallHalfSpace.of_separable hS).prod

/-- A closed ball of positive radius in an infinite-dimensional real Banach
space is homeomorphic to a closed half-space by a map matching the boundaries. -/
theorem banach_closedBall_halfSpace (hi : ¬ FiniteDimensional ℝ E) (x : E) {r : ℝ} (hr : 0 < r) :
    ∃ e : ↥(closedBall x r) ≃ₜ E × ℝ≥0, ∀ y, (e y).2 = 0 ↔ y.val ∈ sphere x r :=
  (hasBallHalfSpace hi).of_pos x hr

/-- Every positive-radius sphere in an infinite-dimensional Banach space has
the topology of its ambient space. -/
theorem banach_sphere_homeomorph (hi : ¬ FiniteDimensional ℝ E) (x : E) {r : ℝ} (hr : 0 < r) :
    Nonempty (↥(sphere x r) ≃ₜ E) := by
  obtain ⟨e, he⟩ := banach_closedBall_halfSpace hi x hr
  exact ⟨zeroSectionHomeomorph e sphere_subset_closedBall he⟩

/-- Every infinite-dimensional Banach space absorbs the closed half-line. -/
theorem homeomorph_prod_nnreal (hi : ¬ FiniteDimensional ℝ E) : Nonempty ((E × ℝ≥0) ≃ₜ E) := by
  obtain ⟨S, hc, hs, -, hS⟩ :=
    exists_separable_closed_subspace hi (A := ∅) countable_empty.isSeparable
  obtain ⟨a, -⟩ := HasBallHalfSpace.of_separable hS
  let b := a.symm.trans (closedBall_homeomorph hS 0 zero_lt_one).some
  let d := (normPreservingSplit S).trans (Homeomorph.prodComm _ _)
  exact ⟨((d.prodCongr (Homeomorph.refl _)).trans (Homeomorph.prodAssoc _ _ _)).trans
    (((Homeomorph.refl _).prodCongr b).trans d.symm)⟩

/-- Every positive-radius closed ball in an infinite-dimensional real Banach
space has the topology of the ambient space. -/
theorem banach_closedBall_homeomorph (hi : ¬ FiniteDimensional ℝ E) (x : E)
    {r : ℝ} (hr : 0 < r) : Nonempty (↥(closedBall x r) ≃ₜ E) := by
  obtain ⟨a, -⟩ := banach_closedBall_halfSpace hi x hr
  exact ⟨a.trans (homeomorph_prod_nnreal hi).some⟩

/-- The boundary of a bounded convex body in any infinite-dimensional Banach
space has the topology of the ambient space. -/
theorem banach_frontier_homeomorph (hi : ¬ FiniteDimensional ℝ E)
    {A : Set E} (hc : Convex ℝ A) (hn : (interior A).Nonempty) (hb : IsBounded A) :
    Nonempty (↥(frontier A) ≃ₜ E) := by
  obtain ⟨e, -, -, he⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall hc hn hb
  exact ⟨((e.image _).trans (.setCongr he)).trans (banach_sphere_homeomorph hi 0 zero_lt_one).some⟩

end TopologyByExample.Banach
