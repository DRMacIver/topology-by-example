/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianEndActions
public import TopologyByExample.Theorems.ArtinianEndCoherence
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# Properties of a space extended by an Artinian summand

An initial chain, the group of homeomorphisms, cardinality and covering
properties can be prescribed independently by choosing the two summands.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.ArtinianEnds.End

universe u

variable {Z T : Type u} [TopologicalSpace Z] [TopologicalSpace T]

/-- The ordinal sum with a nonempty upper summand preserves initial chains
and computes covering properties, cardinality and the homeomorphism group. -/
theorem properties [ArtinianSpace Z] [ArtinianSpace T] [T0Space Z] [T0Space T]
    [Nonempty T] {k : ℕ} (h : InitialChain Z k) :
    ArtinianSpace (End Z T) ∧ T0Space (End Z T) ∧ InitialChain (End Z T) k ∧
    HasGenericPoint (End Z T) ∧ #(End Z T) = #Z + #T ∧
    Nonempty ((Z ≃ₜ Z) × (T ≃ₜ T) ≃* (End Z T ≃ₜ End Z T)) ∧
    (LocallyFiniteSpace (End Z T) ↔ Finite Z ∧ LocallyFiniteSpace T) ∧
    (LocallyCountableSpace (End Z T) ↔ Countable Z ∧ LocallyCountableSpace T) ∧
    (CompactSpace (End Z T) ↔ CompactSpace T) ∧
    (CountablyCompactSpace (End Z T) ↔ CountablyCompactSpace T) ∧
    (LindelofSpace (End Z T) ↔ LindelofSpace T) ∧
    (HasClosedPoint (End Z T) ↔ HasClosedPoint T) ∧
    (UltraconnectedSpace (End Z T) ↔ UltraconnectedSpace T) ∧
    ((∀ S : Set (End Z T), IsClosed S → S.Nonempty → ¬S.Countable) ↔
      ∀ S : Set T, IsClosed S → S.Nonempty → ¬S.Countable) ∧
    (CoherentSpace (End Z T) ↔ CoherentSpace Z ∧ CoherentSpace T ∧
      (CompactSpace Z ∨ ∀ s t : T, ∃ u, u ⤳ s ∧ u ⤳ t)) := by
  refine ⟨inferInstance, inferInstance, initial h, generic_of_initial (initial h), ?_,
    actions, locallyFinite_iff, locallyCountable_iff, compact_iff, countablyCompact_iff,
    lindelof_iff, closedPoint_iff, ultra_iff, uncountableClosed_iff, coherent_iff⟩
  rw [Cardinal.mk_congr (equivSum (Z := Z) (T := T)), mk_sum, lift_id, lift_id]

end TopologyByExample.ArtinianEnds.End
