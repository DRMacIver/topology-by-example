/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaCardinal
public import TopologyByExample.Spaces.HomogeneousSigmaCompact
public import TopologyByExample.Spaces.HomogeneousSigmaConnected
public import TopologyByExample.Spaces.HomogeneousSigmaContractible
public import TopologyByExample.Spaces.HomogeneousSigmaCovers
public import TopologyByExample.Spaces.HomogeneousSigmaDensity
public import TopologyByExample.Spaces.HomogeneousSigmaErdos
public import TopologyByExample.Spaces.HomogeneousSigmaGame
public import TopologyByExample.Spaces.HomogeneousSigmaKatetov
public import TopologyByExample.Spaces.HomogeneousSigmaWeak
public import TopologyByExample.Spaces.HomogeneousSigmaPseudocompact
public import TopologyByExample.Spaces.HomogeneousSigmaRealcompact
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Property tests for homogeneous Σ-products

Combine the criteria for arbitrary bases with the choice of base
that repeats every value on an uncountable set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

open Cardinal LocalHomotopy

variable {X I : Type}

section Coordinates

variable {A : Type*} [TopologicalSpace X] {b : A → X}

/-- Each projection has an embedded section through every tuple. -/
theorem projections (x : sigmaSet b) (i : A) :
    Continuous (project (b := b) i) ∧ IsOpenMap (project (b := b) i) ∧
      Function.Surjective (project (b := b) i) ∧ IsEmbedding (line x i) ∧
      Function.LeftInverse (project i) (line x i) :=
  ⟨continuous_project i, open_project i, surjective_project i, embedding_line x i,
    project_line x i⟩

/-- Countable sectors are closed retracts in T₁ powers. -/
theorem sectors [T1Space X] {C : Set A} (hc : C.Countable) :
    Continuous (read (b := b) C) ∧ Function.LeftInverse (read C) (fill b hc) ∧
      IsEmbedding (fill b hc) ∧ range (fill b hc) = sector b C ∧ IsClosed (sector b C) :=
  ⟨continuous_read C, read_fill hc,
    Function.LeftInverse.isEmbedding (read_fill hc) (continuous_read C) (continuous_fill b hc),
    range_fill hc, closed_sector b C⟩

end Coordinates

theorem t1 [TopologicalSpace X] [T1Space X] : T1Space (Space X I) := inferInstance

theorem nonempty : Nonempty (Space X I) := inferInstance

theorem nontrivial [Nontrivial X] [Nonempty I] : Nontrivial (Space X I) := by
  let i := Classical.arbitrary (X × I)
  have h : Function.LeftInverse (project i) (line (base Prod.fst) i) := project_line _ _
  exact h.injective.nontrivial

theorem continuum [Nontrivial X] [Infinite I] (h : max #X #I = 𝔠) :
    #(Space X I) = 𝔠 := by rw [cardinality, h, continuum_power_aleph0]

theorem power_card [Nontrivial X] [Infinite I] (h : max #X #I = 2 ^ 𝔠) :
    #(Space X I) = 2 ^ 𝔠 := by rw [cardinality, h, ← power_mul, continuum_mul_aleph0]

variable [TopologicalSpace X]

theorem hausdorff [T2Space X] : T2Space (Space X I) := inferInstance

theorem completelyRegular [CompletelyRegularSpace X] : CompletelyRegularSpace (Space X I) :=
  inferInstance

theorem totallyDisconnected [TotallyDisconnectedSpace X] :
    TotallyDisconnectedSpace (Space X I) := inferInstance

theorem containsBeta [Nonempty I] (h : ContainsBetaNat X) : ContainsBetaNat (Space X I) := by
  obtain ⟨e, he⟩ := h.out
  obtain ⟨i⟩ := ‹Nonempty I›
  exact ⟨_, (embedding_line (base Prod.fst) (e (pure 0), i)).comp he⟩

variable [Nontrivial X] [Uncountable I] [T1Space X]

omit [Nontrivial X] in
/-- Three equivalent tests for pointed contractions in the factor. -/
theorem contractions :
    (SemiContractible (Space X I) ↔ Pointed X) ∧
      (ContractibleSpace (Space X I) ↔ Pointed X) ∧
      (Pointed (Space X I) ↔ Pointed X) :=
  ⟨semi_iff, contractible_iff, pointed_iff⟩

omit [T1Space X] in
/-- Connectedness, path connectedness and total path disconnectedness. -/
theorem connectedness :
    (PreconnectedSpace (Space X I) ↔ PreconnectedSpace X) ∧
      (PathPreconnectedSpace (Space X I) ↔ PathPreconnectedSpace X) ∧
      (TotallyPathDisconnectedSpace (Space X I) ↔ TotallyPathDisconnectedSpace X) :=
  ⟨connected_iff, path_iff, pathless_iff⟩

/-- The tests for ω-boundedness and sequential compactness. -/
theorem compactness :
    ((∀ s : Set (Space X I), s.Countable → IsCompact (closure s)) ↔
      ∀ s : Set X, s.Countable → IsCompact (closure s)) ∧
    (SeqCompactSpace (Space X I) ↔ SeqCompactSpace X) :=
  ⟨omegaBounded_iff, seqCompact_iff⟩

omit [T1Space X] in
theorem not_locallyConnected (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (Space X I) := fun hs ↦ h (locallyConnected_of hs)

end TopologyByExample.HomogeneousSigma
