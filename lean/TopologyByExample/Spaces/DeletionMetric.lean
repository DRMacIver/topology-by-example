/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionCategory
public import TopologyByExample.Spaces.DeletionContinuous
public import TopologyByExample.Spaces.DeletionDimension
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.BaireSpace
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# The interval, Cantor space and Baire space with countable deletions

All three refinements are Baire spaces without isolated points.
For the compact originals the refined real functions are bounded.
Baire space has an unbounded continuous coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type}

/-- The underlying set remains uncountable. -/
theorem not_countable_refined [Uncountable X] : ¬Countable (CountableDeletion X) :=
  not_countable (α := X)

/-- The refined space is nonempty if the original one is. -/
theorem nonempty [Nonempty X] : Nonempty (CountableDeletion X) :=
  Nonempty.map mk ‹Nonempty X›

/-- An uncountable refinement has at least two points. -/
theorem nontrivial [Uncountable X] : Nontrivial (CountableDeletion X) :=
  inferInstanceAs (Nontrivial X)

variable [TopologicalSpace X]

/-- Second countability in particular gives countable tightness. -/
theorem tight [SecondCountableTopology X] : CountablyTightSpace X :=
  CompactHausdorff.sequential_countablyTight

/-- A nonempty crowded Baire T₁ original must be uncountable. -/
theorem uncountable [Nonempty X] [T1Space X] [BaireSpace X] (hn : ¬HasIsolatedPoint X) :
    Uncountable X :=
  ⟨fun _ ↦ uncountable_open hn _ isOpen_univ univ_nonempty (to_countable _)⟩

/-- The original interval has no isolated point. -/
theorem interval_crowded : ¬HasIsolatedPoint unitInterval :=
  fun _ ↦ not_subsingleton unitInterval PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton

/-- Countable powers of nontrivial spaces have no isolated points. -/
theorem power_crowded [Nontrivial X] : ¬HasIsolatedPoint (ℕ → X) :=
  PolishSpaces.piNat_not_hasIsolatedPoint

/-- All continuous real functions on the refinement of a crowded compact
Hausdorff space are bounded. -/
theorem pseudocompact [CompactSpace X] [T2Space X] (hn : ¬HasIsolatedPoint X) :
    PseudocompactSpace (CountableDeletion X) := by
  refine (pseudocompact_iff (uncountable_open hn)).mpr ⟨fun f ↦ ?_⟩
  have hc := isCompact_range f.continuous
  exact ⟨hc.bddAbove, hc.bddBelow⟩

end TopologyByExample.CountableDeletion
