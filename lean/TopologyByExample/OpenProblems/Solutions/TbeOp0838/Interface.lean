/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Ordinals
public import Mathlib.Topology.UnitInterval
import TopologyByExample.Theorems.Morita.LemmaG

/-!
# Countable patterns in the matrix of a subspace of the cube

A single matrix must work for every family of countable supports.
After fixing a root and enumerating the remaining entries, every
subfamily of full size realizes any prescribed cross matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

/-- Realization of every countable pattern between two separated tuples in a large family. -/
def Patterns (c : Index → Index → unitInterval) : Prop :=
  ∀ U : Index → Set Index, (∀ i, (U i).Countable) → (∀ i, i ∈ U i) →
    ∃ (T R : Set Index) (P : Type) (_ : Countable P) (a : Index → P → Index),
      #T = L ∧ R.Countable ∧ (∀ i ∈ T, ∀ r ∈ R, r < i) ∧
      (∀ i ∈ T, U i = R ∪ range (a i) ∧ Function.Injective (a i) ∧ ∀ s, i ≤ a i s) ∧
      (∀ S ⊆ T, #S = L → ∀ m : P → P → unitInterval, ∃ i ∈ S, ∃ j ∈ S, i < j ∧
        ∀ s t, a i s < a j t ∧ c (a i s) (a j t) = m s t)

/-- Thinning for fewer than L colors. -/
theorem thin {S : Set Index} (hs : #S = L) {D : Type} (f : Index → D) (hd : #D < L) :
    ∃ d, #↥(S ∩ f ⁻¹' {d}) = L := by
  obtain ⟨d, he⟩ := Morita.exists_fiber_card_le regular_L hs.ge f hd
  exact ⟨d, le_antisymm ((mk_subtype_le _).trans_eq (mk_ix L)) he⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
