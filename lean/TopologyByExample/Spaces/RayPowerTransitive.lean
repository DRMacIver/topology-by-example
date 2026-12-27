/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerBasis
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Transitivity in closed-ray powers

Order automorphisms of a factor are homeomorphisms. They can be
chosen independently at the various coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology WithUpperSet

variable {I A : Type} [LinearOrder A]

/-- The automorphisms of the underlying order act transitively. -/
def TransitiveOrder (A : Type) [LinearOrder A] : Prop :=
  ∀ a b : A, ∃ e : A ≃o A, e a = b

theorem homogeneous (h : TransitiveOrder A) : HomogeneousSpace (Space I A) := by
  refine ⟨fun x y ↦ ?_⟩
  choose e he using fun i ↦ h (ofUpperSet (x i)) (ofUpperSet (y i))
  let f (i : I) : WithUpperSet A ≃ₜ WithUpperSet A := {
    toEquiv := (e i).toEquiv
    continuous_toFun := continuous_def.mpr fun U hu ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ hab ha ↦
        Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu ((e i).monotone hab) ha
    continuous_invFun := continuous_def.mpr fun U hu ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ hab ha ↦
        Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu ((e i).symm.monotone hab) ha }
  exact ⟨_root_.Homeomorph.piCongrRight f, funext he⟩

theorem transitive_add [AddCommGroup A] [IsOrderedAddMonoid A] : TransitiveOrder A :=
  fun a b ↦ ⟨OrderIso.addLeft (b - a), sub_add_cancel b a⟩

end TopologyByExample.RayPowers
