/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.SeparationMore
import Mathlib.Tactic.TypeStar

/-!
# Closed discrete covers and Gδ sets

A countable cover by closed discrete sets makes every subset a Gδ.
For the converse a discrete layer in a T₁ space is locally closed,
so it suffices that each open set be a countable union of closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- The complement of a set is the union of its closed traces on the layers. -/
theorem SigmaClosedDiscreteSpace.isGδ [SigmaClosedDiscreteSpace X] (S : Set X) : IsGδ S := by
  obtain ⟨A, hc, hd⟩ := out (X := X)
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ (Sᶜ ∩ A n)ᶜ,
    fun n ↦ (isClosed_of_subset_discrete_closed inter_subset_right (hd n).2
      (hd n).1).isOpen_compl, ?_⟩
  rw [← compl_iUnion, ← inter_iUnion, hc, inter_univ, compl_compl]

/-- Every σ-closed-discrete space is a Gδ space. -/
theorem SigmaClosedDiscreteSpace.gDeltaSpace [SigmaClosedDiscreteSpace X] : GDeltaSpace X :=
  ⟨fun {_} _ ↦ SigmaClosedDiscreteSpace.isGδ _⟩

private theorem closed_layers [GDeltaSpace X] [T1Space X] {A : Set X} (ha : IsDiscrete A) :
    ∃ F : ℕ → Set X, (⋃ n, F n) = A ∧ ∀ n, IsClosed (F n) := by
  obtain ⟨U, Z, hu, hz, rfl⟩ := ha.isLocallyClosed
  obtain ⟨V, hv, he⟩ := (GDeltaSpace.out hu.isClosed_compl).eq_iInter_nat
  refine ⟨fun n ↦ (V n)ᶜ ∩ Z, ?_, fun n ↦ (hv n).isClosed_compl.inter hz⟩
  rw [← iUnion_inter, ← compl_iInter, ← he, compl_compl]

/-- In a T₁ Gδ space every countable discrete cover can be refined to a
countable closed discrete cover. -/
theorem SigmaDiscreteSpace.sigmaClosedDiscrete [SigmaDiscreteSpace X] [T1Space X]
    [GDeltaSpace X] : SigmaClosedDiscreteSpace X := by
  obtain ⟨A, hc, hd⟩ := out (X := X)
  choose F hf hh using fun n ↦ closed_layers (hd n)
  refine ⟨fun n ↦ F (Nat.unpair n).1 (Nat.unpair n).2, eq_univ_of_forall fun x ↦ ?_,
    fun n ↦ ⟨hh _ _, (hd (Nat.unpair n).1).mono ?_⟩⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ n, A n)
    rw [← hf] at hi
    obtain ⟨j, hj⟩ := mem_iUnion.mp hi
    exact mem_iUnion.mpr ⟨Nat.pair i j, by simpa only [Nat.unpair_pair] using hj⟩
  rw [← hf]
  exact subset_iUnion _ _

end TopologyByExample
