/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Spaces.ExceptionalStar
public import TopologyByExample.Spaces.BernsteinCompactFan
import all TopologyByExample.Spaces.BernsteinCompactFan
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Further selections on two fans

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.FanCorollaries

open BernsteinCompactFan FrontierMined

private theorem strategic : CoverGames.Wins .point .one .history Fan := by
  apply CoverGames.strategic_of_cocountable Fan.tip
  intro U hu ht
  apply ((exceptions hu ht).image Fan.pt).mono
  rintro (_ | i) hi
  · exact (hi ht).elim
  exact ⟨i, hi, rfl⟩

/-- TBE-OP-11304. The compactly coherent fan has no Markov Menger strategy. -/
theorem compactFan : RankedTriple0192 :=
  ⟨Fan, inferInstance, inferInstance, fun h ↦ not_sigmaRelative
    (CoverGames.sigmaRelative_of_markov h), strategic⟩

/-- TBE-OP-11367. The fan has countable tightness. -/
theorem countableTightness : RankedTriple0524 :=
  ⟨Fan, inferInstance, CompactHausdorff.sequential_countablyTight, not_sigmaRelative, strategic⟩

/-- TBE-OP-11450. The fan is sequential and fails σ-compactness. -/
theorem sequentialFan : RankedTriple0783 :=
  ⟨Fan, inferInstance, inferInstance, not_sigmaCompact, strategic⟩

/-- TBE-OP-11442. The arc connected star admits injective paths. -/
theorem injectiveStar : RankedTriple0749 :=
  ⟨ExceptionalStar.Star, inferInstance, inferInstance, ExceptionalStar.not_markov,
    ExceptionalStar.strategic⟩

end TopologyByExample.OpenProblems.Resolved.FanCorollaries
