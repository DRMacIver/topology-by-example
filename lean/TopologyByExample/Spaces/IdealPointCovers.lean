/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointClosure
public import TopologyByExample.Theorems.IsolatedLayers
public import TopologyByExample.Theorems.Collectionwise

/-!
# Selection games and monotone normality of ideal spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace System

open CoverGames
variable {D : Type} (I : System D)

/-- An open neighbourhood of the added point leaves countably many exceptions. -/
theorem exceptions (U : Set I.Domain) (hu : IsOpen U) (hx : I.star ∈ U) : Uᶜ.Countable := by
  apply ((I.countable (I.isOpen_iff.mp hu hx)).image I.point).mono
  intro x h
  cases x with
  | none => exact (h hx).elim
  | some d => exact ⟨d, h, rfl⟩

theorem strategic : Wins .point .one .history I.Domain :=
  strategic_of_cocountable I.star I.exceptions

theorem lindelof : LindelofSpace I.Domain :=
  menger_lindelof I.strategic.finite.selection

theorem omega : Wins .omega .one .sequence I.Domain :=
  omegaRothberger_of_countable_compl (finite_singleton I.star) fun U hu hs ↦
    I.exceptions U hu (singleton_subset_iff.mp hs)

theorem monotone : MonotonicallyNormalSpace I.Domain := by
  classical
  let m (x : I.Domain) (U : Set I.Domain) := if x = I.star then U else {x}
  have sub (x U) (h : x ∈ U) : m x U ⊆ U := by
    unfold m
    split
    · exact Subset.rfl
    exact singleton_subset_iff.mpr h
  constructor
  refine ⟨m, ?_, fun x U _ hx y V _ hy hm ↦ ?_⟩
  · intro x U hu hx
    cases x with
    | none =>
      change IsOpen (m I.star U) ∧ I.star ∈ m I.star U
      simp only [m, ite_true]
      exact ⟨hu, hx⟩
    | some d =>
      change IsOpen (m (I.point d) U) ∧ I.point d ∈ m (I.point d) U
      simp only [m, ite_eq_right (I.point_ne _), mem_singleton_iff, and_true]
      exact I.isOpen_point _
  obtain ⟨z, hz, hz'⟩ := hm
  by_cases h : x = I.star
  · by_cases h' : y = I.star
    · exact Or.inl (h.symm ▸ h' ▸ hy)
    have hzy : z = y := by simpa [m, h'] using hz'
    exact Or.inr (hzy ▸ sub x U hx hz)
  have hzx : z = x := by simpa [m, h] using hz
  exact Or.inl (hzx ▸ sub y V hy hz')

end System

end TopologyByExample.IdealPoint
