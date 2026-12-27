/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.MooreLine
public import TopologyByExample.Theorems.MaltsevCompact.K.MooreWinding

/-!
# Detecting a nonzero reduced class by the determinant

A stable trivialization of the clutching line would carry the
stabilized cylinder frame to a square matrix. Its determinant has all
the properties excluded by the winding obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

namespace Moore

open ContinuousLinearMap

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]

/-- Stabilize the cylinder frame by an identity map. -/
def stabilized (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V] (r : I) (z : Circle) :
    (ℂ × V) →L[ℂ] (ℂ × ℂ) × V :=
  (frame r z).prodMap 1

theorem stabilized_apply (r : I) (z : Circle) (v : ℂ × V) :
    stabilized V r z v = (frame r z v.1, v.2) := rfl

theorem stabilized_inj (r : I) (z : Circle) : Injective (stabilized V r z) := by
  intro v w h
  have e : frame r z v.1 = frame r z w.1 := congrArg Prod.fst h
  exact Prod.ext ((dual_frame r z v.1).symm.trans
    ((congrArg (dual r z) e).trans (dual_frame r z w.1)))
    (show (stabilized V r z v).2 = (stabilized V r z w).2 from congrArg Prod.snd h)

theorem stabilized_zero (z : Circle) : stabilized V 0 z = stabilized V 0 1 := by
  refine ContinuousLinearMap.ext fun v ↦ ?_
  rw [stabilized_apply, stabilized_apply, frame_zero, frame_zero]

/-- Diagonal matrix multiplying only the first coordinate. -/
def diagonal (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V] (z : Circle) :
    (ℂ × V) →L[ℂ] (ℂ × V) :=
  ((z : ℂ) • (1 : ℂ →L[ℂ] ℂ)).prodMap 1

theorem stabilized_one (w z : Circle) :
    stabilized V 1 (w * z) = (stabilized V 1 z).comp (diagonal V w) := by
  refine ContinuousLinearMap.ext fun v ↦ ?_
  change (frame 1 (w * z) v.1, v.2) = (frame 1 z ((w : ℂ) * v.1), v.2)
  rw [frame_one, frame_one, Circle.coe_mul, mul_comm (w : ℂ), mul_assoc]

variable [FiniteDimensional ℂ V]

theorem continuous_stabilized : Continuous (uncurry (stabilized V)) := by
  apply continuous_clm_apply.mpr
  exact fun v ↦ (continuous_frame.clm_apply continuous_const).prodMk continuous_const

theorem diagonal_det (z : Circle) : (diagonal V z).det = (z : ℂ) := by
  change LinearMap.det ((((z : ℂ) • (1 : ℂ →ₗ[ℂ] ℂ))).prodMap (1 : V →ₗ[ℂ] V)) = _
  rw [LinearMap.det_prodMap, LinearMap.det_ring, map_one LinearMap.det, mul_one]
  exact mul_one (z : ℂ)

theorem stabilization_impossible (f : M → ((ℂ × ℂ) × V) →L[ℂ] (ℂ × V))
    (hf : Continuous f)
    (hi : ∀ r z, Injective ((f (point r z)).comp (stabilized V r z))) : False := by
  let A : I × Circle → (ℂ × V) →L[ℂ] (ℂ × V) :=
    fun p ↦ (f (point p.1 p.2)).comp (stabilized V p.1 p.2)
  have hA : Continuous A := (hf.comp continuous_point).clm_comp continuous_stabilized
  refine winding_obstruction (fun p ↦ (A p).det) (continuous_det.comp hA) ?_ ?_ ?_
  · intro p h
    exact (LinearMap.det_eq_zero_iff_ker_ne_bot.mp h)
      (LinearMap.ker_eq_bot.mpr (hi p.1 p.2))
  · intro z
    simp only [A, zero z 1, stabilized_zero z]
  · intro d z
    have he : A (1, phase d * z) = (A (1, z)).comp (diagonal V (phase d)) := by
      simp only [A, top, stabilized_one]
      rfl
    rw [he, mul_comm, ← diagonal_det (V := V)]
    exact LinearMap.det_comp _ _

variable {G : Type} [Group G]

theorem reduced_ne_zero (G : Type) [Group G] : reduced G ≠ 0 := by
  intro h
  obtain ⟨W, f, g, hl, _⟩ := stable (sub_eq_zero.mp h)
  let a : M → ((ℂ × ℂ) × W) →L[ℂ] (ℂ × W) := fun y ↦ f.a ((), y)
  have ha : Continuous a := f.cont.comp (continuous_const.prodMk continuous_id)
  refine stabilization_impossible a ha fun r z v w e ↦ ?_
  have hd (u : ℂ × W) :
      g.a ((), point r z) (a (point r z) (stabilized W r z u)) = stabilized W r z u :=
    hl _ _ (Prod.ext (line_frame () r z u.1) rfl)
  exact stabilized_inj r z ((hd v).symm.trans
    ((congrArg (g.a ((), point r z)) e).trans (hd w)))

end Moore

end TopologyByExample.MaltsevCompact.K
