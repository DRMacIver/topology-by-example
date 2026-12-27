/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Space
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.Convex.Basic

/-!
# Straight paths between compatible parameters

With the additional coordinates held fixed, a line segment between
two allowed parameters stays allowed. Its image approaches a point
uniformly as the endpoints coalesce.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval NNReal

namespace TopologyByExample.GateRigid

open Gate

/-- The straight path between two parameter sequences. -/
def interpolate (x y : Parameters) (t : I) : Parameters := fun n ↦
  unitInterval.toNNReal (unitInterval.symm t) * x n + unitInterval.toNNReal t * y n

@[simp] theorem interpolate_zero (x y : Parameters) : interpolate x y 0 = x := by
  funext n
  simp [interpolate]

@[simp] theorem interpolate_one (x y : Parameters) : interpolate x y 1 = y := by
  funext n
  simp [interpolate]

theorem interpolate_self (x : Parameters) (t : I) : interpolate x x t = x := by
  funext n
  simp [interpolate, ← add_mul]

theorem continuous_interpolate (x : Parameters) :
    Continuous (fun z : Parameters × I ↦ interpolate x z.1 z.2) := by
  refine continuous_pi fun n ↦ ?_
  exact ((unitInterval.toNNReal_continuous.comp
    (unitInterval.continuous_symm.comp continuous_snd)).mul continuous_const).add
      ((unitInterval.toNNReal_continuous.comp continuous_snd).mul
        ((continuous_apply n).comp continuous_fst))

theorem allowed_interpolate {m : Cell} {j : Index} {x y : Parameters}
    (hx : Allowed j x m) (hy : Allowed j y m) (t : I) : Allowed j (interpolate x y t) m := by
  rcases hx with hx | h
  · rcases hy with hy | h
    · exact .inl (convex_Icc _ _ hx hy (unitInterval.symm t).property.1 t.property.1
        (sub_add_cancel 1 (t : ℝ)))
    exact .inr h
  exact .inr h

/-- Straight paths from a fixed point to nearby parameters stay
inside any prescribed neighbourhood. -/
theorem near_interpolate {x : Parameters} {U : Set Parameters} (hu : U ∈ 𝓝 x) :
    ∀ᶠ y in 𝓝 x, ∀ t, interpolate x y t ∈ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  have hs : ({x} : Set Parameters) ×ˢ (univ : Set I) ⊆
      (fun z : Parameters × I ↦ interpolate x z.1 z.2) ⁻¹' V := by
    rintro ⟨y, t⟩ ⟨rfl : y = x, -⟩
    exact mem_preimage.mpr ((interpolate_self _ _).symm ▸ hx)
  obtain ⟨A, T, ha, -, hA, hT, h⟩ := generalized_tube_lemma isCompact_singleton isCompact_univ
    (ho.preimage (continuous_interpolate x)) hs
  filter_upwards [ha.mem_nhds (hA (mem_singleton x))] with y hy t
  exact hv (h (show (y, t) ∈ A ×ˢ T from ⟨hy, hT (mem_univ t)⟩))

end TopologyByExample.GateRigid
