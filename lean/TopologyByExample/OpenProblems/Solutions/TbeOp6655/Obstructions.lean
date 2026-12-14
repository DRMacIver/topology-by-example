/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.UltraconnectedFixedPoints
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07

/-!
# Restrictions on ultraconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions

open FrontierMined UltraconnectedSpace

private theorem fixedPoint_contractible {X : Type} [TopologicalSpace X]
    [UltraconnectedSpace X] [FixedPointProperty X] : ContractibleSpace X := by
  obtain ⟨z, hz⟩ := exists_common_specialization (X := X)
  exact SpecializationContractions.contractible_of_extremum z (.inl hz)

/-- TBE-OP-7321 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op7321 : ¬ Curated100Frontier7321 := by
  rintro ⟨X, _, _, _, h⟩
  have : ContractibleSpace X := fixedPoint_contractible
  exact h inferInstance

/-- TBE-OP-7881 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op7881 : ¬ Curated100Frontier7881 := by
  rintro ⟨X, _, _, _, h⟩
  exact h fullyT4_of_fixedPointProperty

/-- TBE-OP-8571 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op8571 : ¬ Curated100Frontier8571 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-9402 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9402 : ¬ Curated100Frontier9402 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h seqCompactSpace_of_compactSpace_of_ultraconnectedSpace

/-- TBE-OP-9403 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9403 : ¬ Curated100Frontier9403 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h ⟨inferInstance, inferInstance⟩

/-- TBE-OP-9618 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9618 : ¬ Curated100Frontier9618 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-9742 is ruled out by countable compactness and ultraconnectedness. -/
theorem op9742 : ¬ Curated100Frontier9742 := by
  rintro ⟨X, _, _, _, h⟩
  exact h seqCompact_of_countablyCompact

/-- TBE-OP-9794 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9794 : ¬ Curated100Frontier9794 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-9887 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9887 : ¬ Curated100Frontier9887 := by
  rintro ⟨X, _, _, _, h⟩
  exact h fixedPoint_contractible

/-- TBE-OP-9976 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9976 : ¬ Curated100Frontier9976 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-10169 is ruled out by a countable dispersion set and ultraconnectedness. -/
theorem op10169 : ¬ Curated100Frontier10169 := by
  rintro ⟨X, _, _, _, h⟩
  have : SigmaCompactSpace X := sigmaCompact_of_countableDispersion
  exact h inferInstance

/-- TBE-OP-10405 is ruled out by a countable dispersion set and ultraconnectedness. -/
theorem op10405 : ¬ Curated100Frontier10405 := by
  rintro ⟨X, _, _, _, h⟩
  exact h sigmaCompact_of_countableDispersion

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions
