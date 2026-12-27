/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Pieces
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.SpecializationContractions
public import Mathlib.Topology.Homotopy.Equiv

/-!
# The base is a dense deformation retract

A cut point away from the row sites remains a cut point. In the opposite
direction dense connected punctured bases suffice for all deletions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

open ContinuousMap

/-- Collapsing all additional points to their sites is a homotopy equivalence. -/
def retract : Space A S T ≃ₕ A.B where
  toFun := ⟨foot, continuous_foot⟩
  invFun := ⟨base, continuous_base⟩
  left_inv := SpecializationContractions.homotopic_of_specializes foot_specializes
  right_inv := Homotopic.refl _

instance [PreconnectedSpace A.B] : PreconnectedSpace (Space A S T) := by
  constructor
  exact (isPreconnected_range continuous_base).subset_closure (subset_univ _)
    fun x _ ↦ dense_base x

instance [ConnectedSpace A.B] : ConnectedSpace (Space A S T) where
  toNonempty := ⟨base A.p.val⟩

omit [TopologicalSpace S] [TopologicalSpace T] in
theorem foot_unique {b : A.B} (hb : b ∉ A.D) {x : Space A S T} (h : foot x = b) :
    x = base b := by
  subst b
  cases x with
  | base => rfl
  | row r _ => exact (hb r.1.property).elim
  | left => exact (hb A.p.property).elim
  | right => exact (hb A.q.property).elim

theorem has_cut [ConnectedSpace A.B]
    (h : ∃ b ∉ A.D, ¬IsPreconnected ({b}ᶜ : Set A.B)) : HasCutPoint (Space A S T) := by
  obtain ⟨b, hb, hc⟩ := h
  refine ⟨base b, fun g ↦ hc ?_⟩
  have he : foot '' ({base b}ᶜ : Set (Space A S T)) = {b}ᶜ := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩ h'
      exact hy (foot_unique hb h')
    · exact fun hx ↦ ⟨base x, fun h' ↦ hx (base.inj h'), rfl⟩
  rw [← he]
  exact g.image _ continuous_foot.continuousOn

theorem no_cut (h : ∀ b : A.B, IsPreconnected ({b}ᶜ : Set A.B) ∧ Dense ({b}ᶜ : Set A.B)) :
    ¬HasCutPoint (Space A S T) := by
  intro hc
  obtain ⟨x, hx⟩ := hc.exists_point
  obtain ⟨hp, hd⟩ := h (foot x)
  apply hx
  refine (hp.image base continuous_base.continuousOn).subset_closure ?_
    (fun y _ ↦ dense_base.dense_image continuous_base hd y)
  rintro _ ⟨b, hb, rfl⟩ he
  exact hb (congrArg foot (show base b = x from he))

end Space

end TopologyByExample.CoreCube
