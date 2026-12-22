/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleModels
import all TopologyByExample.Slices.FiniteT0.ArtinianTipSource

/-!
# Rigid equators for two open-ended arms

The finite equator has two open singletons. Its suspension supplies all
the algebraic signs. The test for pointed contractions can already be
decided on the equator or its suspension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.FinitePoset.Extended.Poles

open Set FastCap Decoration FrameOrder

/-- Rigid equators with their suspension data. -/
@[expose] def Equators (w : ℕ) (p : Bool) : Prop :=
  ∃ (k : Kind) (F : Type) (_ : TopologicalSpace F) (_ : Finite F) (_ : T0Space F)
    (_ : RigidSpace F), Matches k.target w p ∧
    (∃ x y : F, IsOpen ({x} : Set F) ∧ IsOpen ({y} : Set F) ∧ x ≠ y) ∧
    Signature (TwoPoleExtension F) k ∧
    (AdmitsHSpaceStructure (TwoPoleExtension F) ↔ k.unitSign = true) ∧
    (p = true → ∃ x : F, ∀ y, y ⤳ x) ∧
    (p = false → ¬Contracts (TwoPoleExtension F))

/-- The equator can realise each choice of suspension data. -/
theorem freeWord {w : ℕ} {p : Bool} (k : Kind) (ht : Matches k.target w p) :
    Equators w p := by
  obtain ⟨F, _, _, _, h, _⟩ := prepare k 0
  let : TopologicalSpace F := Topology.upperSet _
  let : Topology.IsUpperSet F := ⟨rfl⟩
  have : T0Space F := t0Space_of_isUpperSet
  have : RigidSpace F := rigidSpace_iff.mpr h.rigid
  have : Finite (TwoPoleExtension F) := TwoPoleExtension.finite_iff.mpr inferInstance
  have : Nonempty (TwoPoleExtension F) := ⟨TwoPoleExtension.pole true⟩
  have := Suspension.preconnectedSpace (V := F)
  have : PreconnectedSpace (TwoPoleExtension F) :=
    (Suspension.homeomorph F).surjective.denseRange.preconnectedSpace
      (Suspension.homeomorph F).continuous
  have s := signature h.toSource
  refine ⟨k, F, inferInstance, inferInstance, inferInstance, inferInstance, ht, ?_, s, ?_, ?_, ?_⟩
  · have hm (x : F) (hx : IsMax x) : IsOpen ({x} : Set F) := by
      apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
      rintro _ z h rfl
      exact (le_antisymm h (hx h)).symm
    obtain ⟨x, y, hx, hy, hn⟩ := h.maxima
    exact ⟨x, y, hm _ hx, hm _ hy, hn⟩
  · exact Iff.trans ⟨fun _ ↦ FiniteOpens.contractible FiniteOpens.of_finite,
      fun _ ↦ FiniteOpens.admitsHSpace FiniteOpens.of_finite⟩ s.unit
  · intro hp
    obtain ⟨x, hx⟩ := h.bottom (ht.1.trans hp)
    exact ⟨x, fun y ↦ Topology.IsUpperSet.specializes_iff_le.mpr (hx y)⟩
  exact fun hp ↦ not_pointed h.toSource (ht.1.trans hp)

end TopologyByExample.FinitePoset.Extended.Poles
