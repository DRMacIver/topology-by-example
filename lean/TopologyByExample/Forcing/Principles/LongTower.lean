/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Theorems.UniverseProperties.TowerlessCompactum
import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Forcing.Ambient.Cardinals
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Towers of length `ω₂` in a transitive model

We state for a transitive model of ZFC that there is no tower of length `ω₂` in the power set of
`ω`, we express this by a closed sentence of set theory, and we show that in the universe of all
sets the statement says that there is no tower of length `ω₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- In the model `M` there is no tower of length `ω₂`, that is, no strictly almost decreasing
sequence of length `ω₂` of infinite subsets of `ω` without an infinite pseudointersection. -/
@[expose] def NoTowerOfLengthOmegaTwoIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ¬ ∃ T ∈ M, IsTowerIn M (aleph2In M) T

/-- A closed sentence expressing that there is no tower of length `ω₂`, in every transitive
model. -/
theorem NoTowerOfLengthOmegaTwoIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ NoTowerOfLengthOmegaTwoIn M :=
  HasSentence.of_uniform (by
    unfold NoTowerOfLengthOmegaTwoIn; uform_auto)

/-- In the universe of all sets the internal statement says that there is no tower of length
`ω₂`. -/
theorem noTowerOfLengthOmegaTwoIn_univ_iff :
    NoTowerOfLengthOmegaTwoIn (Set.univ : Set ZFSet.{0}) ↔
      ¬ ExistsTowerOfLength (Cardinal.aleph 2) := by
  rw [NoTowerOfLengthOmegaTwoIn, aleph2In_univ, ← Cardinal.ord_aleph,
    exists_isTowerIn_univ_iff, ExistsTowerOfLength]

end TopologyByExample.Forcing
