/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingSupportFunctions
public import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.SectionCompactTests

/-!
# Testing closed sets in the oscillating supports

The countable function space retract detects the failures of both
compact coherence and pseudoradiality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OscillatingSupports

/-- Compact subsets fail to detect closed sets. -/
theorem not_compactlyCoherent : ¬CompactlyCoherentSpace Space := by
  intro h
  obtain ⟨i, p, hi, hp, he⟩ := function_retract
  exact CpBoolCantor.not_compactlyCoherent (compactlyCoherentSpace_of_retract hi hp he)

/-- A countable closed subspace is not sequential. -/
theorem not_pseudoradial : ¬RadialMore.Pseudo Space := by
  intro h
  obtain ⟨i, p, hi, hp, he⟩ := function_retract
  have : RadialMore.Pseudo CpBoolCantor.Space :=
    RadialMore.Pseudo.of_closedEmbedding (he.isClosedEmbedding hp hi)
  have : Countable CpBoolCantor.Space := CpBoolCantor.countable
  have : LocallyCountableSpace CpBoolCantor.Space := LocallyCountableSpace.of_countable
  exact CpBoolCantor.not_sequential SequenceLimits.sequential

end TopologyByExample.OscillatingSupports
