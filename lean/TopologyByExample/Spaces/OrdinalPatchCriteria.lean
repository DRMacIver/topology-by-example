/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchExamples

/-!
# Comparison criteria for ordinal patch spaces

Collect the tests for the local topology, countable subspaces, compactness
and the special case arising from one closed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches

open Set Filter Topology TopologicalSpace Cardinal

theorem carrier_example (A : Set OmegaOne) (h : IsClosed A) :
    ∃ P : System, P.Carrier A :=
  ⟨_, System.carrier_isolate h⟩

namespace System

variable (P : System)

theorem patch_profile (a : OmegaOne) :
    IsClopen (P.point '' P.patch a) ∧ IsCompact (P.point '' P.patch a) ∧
      ContinuousOn P.point (P.patch a) :=
  ⟨P.clopen_patch a, P.patch_compact a, P.patch_continuous a⟩

theorem base_profile : IsTopologicalBasis P.base ∧ #P.base ≤ ℵ₁ ∧
    ∀ p, IsCompact (P.piece p) ∧ IsOpen (P.piece p) :=
  ⟨P.basis, P.base_size, fun p ↦ ⟨P.piece_compact p, P.piece_open p⟩⟩

theorem subspaces (S : Set P.Space) :
    (SeparableSpace S ↔ S.Countable) ∧ (LindelofSpace S ↔ S.Countable) ∧
    ((∀ U : Set (Set S), (∀ s ∈ U, IsOpen s ∧ s.Nonempty) →
      U.PairwiseDisjoint id → U.Countable) ↔ S.Countable) ∧ (CountableSpread S ↔ S.Countable) :=
  ⟨separable_iff S, lindelof_iff S, ccc_iff S, spread_iff S⟩

theorem compactness_tests :
    (PseudocompactSpace P.Space ↔ P.Ordinary) ∧ (CountablyCompactSpace P.Space ↔ P.Ordinary) ∧
    ((∀ S : Set P.Space, S.Countable → IsCompact (closure S)) ↔ P.Ordinary) :=
  ⟨P.pseudocompact_iff, P.countably_compact_iff, P.bounded_iff⟩

theorem extent_test :
    ((∀ S : Set P.Space, ¬S.Countable → ∃ x, AccPt x (𝓟 S)) ↔ P.Catches) ∧
      (P.Catches ↔ P.Ladders) := ⟨P.extent_iff, P.ladders_iff⟩

variable {P} {A : Set OmegaOne}

theorem Carrier.parts (h : P.Carrier A) :
    IsClopen (P.point '' A) ∧ Nonempty (A ≃ₜ P.point '' A) ∧
      DiscreteTopology (↥(P.point '' A)ᶜ) ∧ CountablyCompactSpace A :=
  ⟨h.clopen, ⟨h.homeo⟩, h.discrete_compl, h.countably_compact⟩

theorem Carrier.small_tests (h : P.Carrier A) :
    (MetrizableSpace P.Space ↔ A.Countable) ∧ (IsGδ (Set.diagonal P.Space) ↔ A.Countable) ∧
      (MetacompactSpace P.Space ↔ A.Countable) ∧ (GDeltaSpace P.Space ↔ A.Countable) ∧
      (DiscreteTopology P.Space ↔ A.Finite) :=
  ⟨h.metrizable_iff, h.diagonal_iff, h.metacompact_iff, h.gdelta_iff, h.discrete_iff⟩

theorem Carrier.large_tests (h : P.Carrier A) :
    (P.Catches ↔ Aᶜ.Countable) ∧ (P.Ordinary ↔ Aᶜ.Finite) :=
  ⟨h.catches_iff, h.ordinary_iff⟩

end System

end TopologyByExample.OrdinalPatches
