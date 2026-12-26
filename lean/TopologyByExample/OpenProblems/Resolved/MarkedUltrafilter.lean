/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.MarkedUltrafilterValues
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CoverGames

/-!
# A countable F-space that fails basic disconnectedness

Putting one isolated point over the ultrafilter limit preserves the
F-space property but prevents cozero complementation. The same countable
example answers TBE-OP-11420, TBE-OP-11473 and TBE-OP-11499.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

private abbrev Example := MarkedUltrafilter.Space Unit

private theorem not_basic : ¬BasicallyDisconnectedSpace Example :=
  fun _ ↦ MarkedUltrafilter.not_cozeroComplemented (I := Unit)
    basicallyDisconnected_cozeroComplemented

/-- TBE-OP-11420. Countability gives countable spread. -/
theorem rankedTriple0674 : RankedTriple0674 := by
  have : Countable Example := MarkedUltrafilter.countable
  exact ⟨Example, inferInstance, not_basic, ⟨fun _ _ ↦ Set.to_countable _⟩,
    MarkedUltrafilter.fSpace⟩

/-- TBE-OP-11473. The only nonisolated point gives normality, hence the
stronger separation of disjoint cozero sets by disjoint zero sets. -/
theorem rankedTriple0877 : RankedTriple0877 := by
  have : Countable Example := MarkedUltrafilter.countable
  have : AlmostDiscreteSpace Example := MarkedUltrafilter.almostDiscrete
  have : FSpace Example := MarkedUltrafilter.fSpace
  refine ⟨Example, inferInstance, not_basic, fun S hS hd ↦ ?_, normal_fSpace_zeroSetF⟩
  exact hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) (fun s hs ↦ (hS s hs).2)

/-- TBE-OP-11499. Enumerating the points gives even a Markov winning strategy. -/
theorem rankedTriple0997 : RankedTriple0997 := by
  have : Countable Example := MarkedUltrafilter.countable
  exact ⟨Example, inferInstance, not_basic, MarkedUltrafilter.fSpace,
    CoverGames.markov_of_countable.strategic.selection⟩

end TopologyByExample.OpenProblems.Resolved
