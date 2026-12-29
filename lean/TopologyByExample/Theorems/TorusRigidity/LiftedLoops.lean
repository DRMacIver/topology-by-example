/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.Algebra.MulAction

/-!
# Endpoint maps for translates of loops

Join a point of a regular covering to its translate by a deck transformation. Lift every
translate of the projected loop with every possible starting point. The endpoints depend
continuously on both parameters, and at the identity they recover the translates of the
original endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function Topology
open scoped unitInterval

namespace TopologyByExample.TorusRigidity

variable {X E Γ : Type*} [TopologicalSpace X] [TopologicalSpace E] [PathConnectedSpace E]
    [Group Γ] [MulAction Γ E] {p : E → X}

/-- Lifting translates of a loop based at the projection of a point, with a prescribed
initial lift in the fibre over the translated base point. -/
theorem exists_endpoint (G : Type*) [Group G] [TopologicalSpace G] [MulAction G X]
    [ContinuousSMul G X] (hp : IsQuotientCoveringMap p Γ) (e : E) (s : Γ) :
    ∃ F : C({z : G × E // z.1 • p e = p z.2}, E),
      (∀ z, p (F z) = p z.val.2) ∧ ∀ (k : Γ) z, z.val = (1, k • e) → F z = k • (s • e) := by
  let Z := {z : G × E // z.1 • p e = p z.2}
  let α := PathConnectedSpace.somePath e (s • e)
  let H : C(I × Z, X) := ⟨fun v ↦ v.2.val.1 • p (α v.1),
    (continuous_subtypeVal.comp continuous_snd).fst.smul
      (hp.continuous.comp (α.continuous.comp continuous_fst))⟩
  let q : C(Z, E) := ⟨fun z ↦ z.val.2, continuous_subtypeVal.snd⟩
  have h₀ (z : Z) : H (0, z) = p (q z) := by
    change z.val.1 • p (α 0) = p z.val.2
    rw [α.source]
    exact z.property
  let L := hp.isCoveringMap.liftHomotopy H q h₀
  have hL (t : I) (z : Z) : p (L (t, z)) = z.val.1 • p (α t) :=
    congrFun (hp.isCoveringMap.liftHomotopy_lifts H q h₀) (t, z)
  refine ⟨⟨fun z ↦ L (1, z), L.continuous.comp (continuous_const.prodMk continuous_id)⟩,
    fun z ↦ ?_, fun k z hz ↦ ?_⟩
  · change p (L (1, z)) = _
    rw [hL, α.target, hp.map_smul]
    exact z.property
  · have he : (fun t ↦ L (t, z)) = (fun t ↦ k • α t) := by
      apply hp.isCoveringMap.eq_of_comp_eq
        (L.continuous.comp (continuous_id.prodMk continuous_const))
        ((hp.continuous_const_smul k).comp α.continuous) _ 0
      · change L (0, z) = k • α 0
        rw [show L (0, z) = q z from hp.isCoveringMap.liftHomotopy_zero H q h₀ z, α.source]
        exact congrArg Prod.snd hz
      · funext t
        change p (L (t, z)) = p (k • α t)
        rw [hL, hz, hp.map_smul]
        exact one_smul _ _
    change L (1, z) = _
    exact (congrFun he 1).trans (congrArg (k • ·) α.target)

end TopologyByExample.TorusRigidity
