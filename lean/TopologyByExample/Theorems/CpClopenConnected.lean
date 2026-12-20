/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpClopen
public import Mathlib.Topology.UnitInterval

/-!
# Pointwise convergence on connected domains with totally disconnected targets

Evaluation and the map by constants are inverse homeomorphisms whenever the
domain is nonempty and connected and the target is totally disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Evaluation on a connected domain identifies the pointwise space
with a totally disconnected target. -/
@[expose] def evalHomeomorph [PreconnectedSpace X] [TotallyDisconnectedSpace Y] (x : X) :
    PointwiseFunctionSpace X Y ≃ₜ Y where
  toFun f := f.toFun x
  invFun y := ⟨ContinuousMap.const X y⟩
  left_inv f := isEmbedding_toFun.injective (funext fun z ↦
    TotallyDisconnectedSpace.eq_of_continuous _ f.toContinuousMap.continuous x z)
  right_inv _ := rfl
  continuous_toFun := continuous_eval _
  continuous_invFun := continuous_induced_rng.mpr (continuous_pi fun _ ↦ continuous_id)

/-- On a connected nonempty domain evaluation is a homeomorphism to a
totally disconnected target. -/
theorem isHomeomorph_eval [PreconnectedSpace X] [TotallyDisconnectedSpace Y] (x : X) :
    IsHomeomorph (fun f : PointwiseFunctionSpace X Y ↦ f.toFun x) :=
  (evalHomeomorph x).isHomeomorph

/-- For connected domains, including the empty domain, compactness of
a totally disconnected target implies compactness of the pointwise space. -/
theorem compact_of_preconnected (hx : PreconnectedSpace X) (ht : TotallyDisconnectedSpace Y)
    (hc : CompactSpace Y) : CompactSpace (PointwiseFunctionSpace X Y) := by
  cases isEmpty_or_nonempty X with
  | inl h =>
    have : Subsingleton (PointwiseFunctionSpace X Y) := isEmbedding_toFun.injective.subsingleton
    infer_instance
  | inr h => exact (evalHomeomorph h.some).symm.compactSpace

/-- The clopen image collapses any connected space to at most one point. -/
theorem subsingleton_clopenImage [PreconnectedSpace X] : Subsingleton (ClopenImage X) := by
  have := zeroDimensional_clopenImage X
  constructor
  intro u v
  obtain ⟨x, rfl⟩ := surjective_toClopenImage u
  obtain ⟨y, rfl⟩ := surjective_toClopenImage v
  exact TotallyDisconnectedSpace.eq_of_continuous _ (toClopenImage X).continuous x y

/-- The clopen image of the interval has one point, and the two constant
functions form a discrete two-point space. -/
theorem bool_interval :
    Nonempty (ClopenImage unitInterval) ∧ Subsingleton (ClopenImage unitInterval) ∧
    Nonempty (PointwiseFunctionSpace unitInterval Bool ≃ₜ Bool) ∧
    ∀ f : PointwiseFunctionSpace unitInterval Bool, ∃ b : Bool, ∀ x, f.toFun x = b :=
  ⟨⟨toClopenImage unitInterval 0⟩, subsingleton_clopenImage, ⟨evalHomeomorph 0⟩,
    fun f ↦ ⟨f.toFun 0, fun x ↦ TotallyDisconnectedSpace.eq_of_continuous _
      f.toContinuousMap.continuous x 0⟩⟩

end TopologyByExample.PointwiseFunctionSpace
