/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianCrownModels
public import TopologyByExample.Theorems.ArtinianEndModels
public import TopologyByExample.Theorems.ArtinianMinSums
import all TopologyByExample.Theorems.ArtinianEndActions
import Mathlib.Tactic.TypeStar

/-!
# Controlling the number of isolated points before pairing

Use a finite lower summand with the desired number of isolated
points. Its homeomorphisms act independently from those of the
upper summand, and the upper summand still determines compactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample

open MinChains (Marks)
open ChainAttachment (Stabilizers)

namespace ArtinianEnds.End

variable {Z T : Type*} [TopologicalSpace Z] [TopologicalSpace T]

/-- The isolated points are exactly those of the lower space when it is nonempty. -/
theorem marks [Nonempty Z] : Nonempty (Marks (End Z T) ≃ Marks Z) := by
  let f : Marks Z → Marks (End Z T) := fun i ↦
    ⟨low i.val, by rw [← image_singleton]; exact low_open.isOpenMap _ i.property⟩
  refine ⟨(Equiv.ofBijective f ⟨fun _ _ h ↦
    Subtype.ext (low.inj (congrArg Subtype.val h)), ?_⟩).symm⟩
  rintro ⟨z | t, hx⟩
  · have ho : IsOpen ({z} : Set Z) := by
      have he : low ⁻¹' ({low z} : Set (End Z T)) = {z} := by ext; simp
      rw [← he]
      exact hx.preimage low_open.continuous
    exact ⟨⟨z, ho⟩, rfl⟩
  have he : low (Classical.arbitrary Z) = high t :=
    (across _ _).mem_open hx (mem_singleton _)
  contradiction

/-- Every point has a nontrivial stabiliser exactly when each summand
does for which the other summand is rigid. -/
theorem stabilizers [ArtinianSpace Z] [ArtinianSpace T] :
    Stabilizers (End Z T) ↔ (RigidSpace T → Stabilizers Z) ∧
      (RigidSpace Z → Stabilizers T) := by
  constructor
  · intro hs
    constructor
    · intro _ z
      obtain ⟨e, he, hn⟩ := hs (low z)
      obtain ⟨f, g, rfl⟩ := split e
      refine ⟨f, low.inj he, fun hh ↦ hn ?_⟩
      rw [hh, RigidSpace.out g]
      exact Homeomorph.ext fun z ↦ by cases z <;> rfl
    intro _ t
    obtain ⟨e, he, hn⟩ := hs (high t)
    obtain ⟨f, g, rfl⟩ := split e
    refine ⟨g, high.inj he, fun hh ↦ hn ?_⟩
    rw [hh, RigidSpace.out f]
    exact Homeomorph.ext fun z ↦ by cases z <;> rfl
  have left {f : Z ≃ₜ Z} (h : f ≠ Homeomorph.refl _) :
      combine f (Homeomorph.refl T) ≠ Homeomorph.refl _ :=
    fun he ↦ h <| Homeomorph.ext fun z ↦ low.inj (DFunLike.congr_fun he (low z))
  have right {g : T ≃ₜ T} (h : g ≠ Homeomorph.refl _) :
      combine (Homeomorph.refl Z) g ≠ Homeomorph.refl _ :=
    fun he ↦ h <| Homeomorph.ext fun t ↦ high.inj (DFunLike.congr_fun he (high t))
  rintro ⟨hz, ht⟩ (z | t)
  · by_cases r : RigidSpace T
    · obtain ⟨f, hf, hn⟩ := hz r z
      exact ⟨_, congrArg low hf, left hn⟩
    obtain ⟨g, hg⟩ : ∃ g : T ≃ₜ T, g ≠ Homeomorph.refl _ := not_forall.mp fun k ↦ r ⟨k⟩
    exact ⟨_, rfl, right hg⟩
  by_cases r : RigidSpace Z
  · obtain ⟨g, hg, hn⟩ := ht r t
    exact ⟨_, congrArg high hg, right hn⟩
  obtain ⟨f, hf⟩ : ∃ f : Z ≃ₜ Z, f ≠ Homeomorph.refl _ := not_forall.mp fun k ↦ r ⟨k⟩
  exact ⟨_, rfl, left hf⟩

end ArtinianEnds.End

namespace TipPair

open ArtinianEnds

universe u

/-- Insert a finite initial section before pairing. Its isolated points count the tips,
and its symmetry group contributes a direct factor. -/
theorem prefixed {F X : Type u} [TopologicalSpace F] [TopologicalSpace X]
    [Finite F] [T0Space F] [Nontrivial (Marks F)] [Infinite X] [T0Space X]
    [ArtinianSpace X] [UltraconnectedSpace X] (hn : ¬CompactSpace X) (k : ℕ) :
    Properties (End F X) k ∧ #(Model (End F X) k) = #X ∧
    (∀ d, CoveringDimLe (Model (End F X) k) d ↔ Nat.card (Marks F) ≤ d + 1) ∧
    Nonempty ((F ≃ₜ F) × (X ≃ₜ X) ≃* (Model (End F X) k ≃ₜ Model (End F X) k)) ∧
    (Stabilizers (Model (End F X) k) ↔ (RigidSpace X → Stabilizers F) ∧
      (RigidSpace F → Stabilizers X)) ∧
    (HomeomorphismFixedPointProperty (Model (End F X) k) ↔
      HomeomorphismFixedPointProperty F ∨ HomeomorphismFixedPointProperty X) := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : Nonempty F := ⟨(Classical.arbitrary (Marks F)).val⟩
  obtain ⟨e⟩ := End.marks (Z := F) (T := X)
  have : Nontrivial (Marks (End F X)) := e.symm.injective.nontrivial
  have : Infinite (End F X) := Infinite.of_injective End.high (fun _ _ h ↦ End.high.inj h)
  have : UltraconnectedSpace (End F X) := End.ultra_iff.mpr inferInstance
  have H := properties (X := End F X) (mt End.compact_iff.mp hn) k
  refine ⟨H, H.size.trans ?_, fun d ↦ (H.dim d).trans ?_,
    ⟨End.actions.some.trans H.groups.some⟩,
    H.stabilizers.trans End.stabilizers, H.homeoFixed.trans End.homeoFixed_iff⟩
  · rw [Cardinal.mk_congr End.equivSum, mk_sum, lift_id, lift_id]
    exact add_eq_right (aleph0_le_mk X)
      ((mk_lt_aleph0_iff.mpr inferInstance).le.trans (aleph0_le_mk X))
  rw [Nat.card_congr e]

end TipPair

end TopologyByExample
