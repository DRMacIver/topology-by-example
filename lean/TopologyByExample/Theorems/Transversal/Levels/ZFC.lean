/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Levels.Normal
import TopologyByExample.Theorems.Transversal.Scale

/-!
# Sharp ZFC separations by tagged levels

The unbounded family with eventually different selections exists on both
sides of the cardinal split 𝔟 = 𝔡 or 𝔟 < 𝔡. Thus neither the two examples
nor the equivalences about Q-sets require any additional hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.TransversalLevels.ZFC

open Cardinals CardinalCharacteristics PsiPartitions

/-- Partial without full on a countably infinite Hausdorff space with
exactly one nonisolated point. -/
theorem exists_countable :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Infinite X ∧ T2Space X ∧
      AlmostDiscreteSpace X ∧ FiniteCantorBendixsonRankSpace X ∧
      StronglyFrechetUrysohn X ∧ FanTightness .one X ∧ Space .three X ∧ ¬Space .two X ∧
      PartialTransversalDichotomy X ∧ ¬FullTransversalDichotomy X ∧
      ∃ x : X, ¬FullAt x ∧ ¬Selects .two x ∧ ∀ y ≠ x, IsOpen ({y} : Set X) := by
  obtain ⟨S, -, hm, hu, hd⟩ := TransversalScale.exists_small_family
  exact TransversalLevels.exists_countable hm hu hd

/-- A separable compact witness attaining the three lower bounds. -/
theorem exists_sharp :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactWitness boundingNumber X ∧
      pseudocharacter ↥(cbDerivedSet (univ : Set X)) = boundingNumber ∧
      character ↥(cbDerivedSet (univ : Set X)) = boundingNumber := by
  obtain ⟨S, hs, hm, hu, hd⟩ := TransversalScale.exists_small_family
  exact TransversalLevels.exists_sharp hs hm hu hd

/-- A Q-set of size at least 𝔟 gives a completely normal sharp witness. -/
theorem exists_completelyNormal_of_qSet {T : Set Bits} (hq : QSet T) (ht : boundingNumber ≤ #T) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompletelyNormalSpace X ∧
      CompactWitness boundingNumber X := by
  obtain ⟨S, hs, hm, hu, hd⟩ := TransversalScale.exists_small_family
  exact TransversalLevels.exists_completelyNormal_of_qSet hs hm hu hd hq ht

/-- The Q-set threshold for completely normal compacta of finite rank. -/
theorem small_q_sets_iff_full_at_finite_rank :
    (∀ T : Set Bits, QSet T → #T < boundingNumber) ↔
      ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X]
        [CompletelyNormalSpace X] [FiniteCantorBendixsonRankSpace X],
        FullTransversalDichotomy X := by
  obtain ⟨S, hs, hm, hu, hd⟩ := TransversalScale.exists_small_family
  exact TransversalLevels.small_q_sets_iff_full_at_finite_rank hs hm hu hd

/-- The same threshold governs completely normal core-compact σ-discrete spaces. -/
theorem small_q_sets_iff_full_coreCompact :
    (∀ T : Set Bits, QSet T → #T < boundingNumber) ↔
      ∀ (X : Type) [TopologicalSpace X] [CoreCompactSpace X] [T2Space X]
        [CompletelyNormalSpace X] [SigmaDiscreteSpace X], FullTransversalDichotomy X := by
  obtain ⟨S, hs, hm, hu, hd⟩ := TransversalScale.exists_small_family
  exact TransversalLevels.small_q_sets_iff_full_coreCompact hs hm hu hd

end TopologyByExample.Alpha.TransversalLevels.ZFC
