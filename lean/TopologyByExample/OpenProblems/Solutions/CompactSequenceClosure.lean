/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactSequenceClosure
public import TopologyByExample.OpenProblems.Solutions.CompactCompletelyNormalFrontier
public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import all TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN

/-!
# Sequential compactness by bounding the closure of a sequence

The Nyikos–Soukup–Veličković coloring only uses ℵ₁ codes. Thus the restricted
coloring axiom available in Model 12 suffices to give countable tightness on
each separable completely normal compactum. Apply Dow–Juhász on the closure
of a sequence, then the tower bound there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Conditional.OtherProperties

open FrontierMined CompactHausdorff Forcing

/-- The same two hypotheses give opposite answers to each of 1342, 1343 and 4870.
The model certificate concerns the hypotheses, with the negative side relative to a
ground model carrying a supercompact cardinal. -/
theorem sequenceClosureSplit :
    (OrdinalCombinatorics.Diamond →
      ChZfcBoundary04CountTightAndNotSeqCompact ∧ ChZfcBoundary05NotSeqCompactAndT5 ∧
      OtherPropsFrontier17T5AndCompactAndNotSeqCompact) ∧
    ((SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) →
      ¬ ChZfcBoundary04CountTightAndNotSeqCompact ∧ ¬ ChZfcBoundary05NotSeqCompactAndT5 ∧
      ¬ OtherPropsFrontier17T5AndCompactAndNotSeqCompact) := by
  constructor
  · intro h
    exact ⟨⟨Fedorchuk.Space h, inferInstance, inferInstance, inferInstance,
      Fedorchuk.countablyTightSpace h, Fedorchuk.not_seqCompactSpace h⟩,
      op1343_of_diamond h, op4870_iff_1343.mpr (op1343_of_diamond h)⟩
  · rintro ⟨hp, ht, ho⟩
    have hn : ¬ ChZfcBoundary05NotSeqCompactAndT5 := by
      rintro ⟨X, _, _, _, hs, _⟩
      exact hs (seqCompact_of_pfa_tower_coloring hp ht ho)
    refine ⟨?_, hn, mt op4870_iff_1343.mp hn⟩
    rintro ⟨X, _, _, _, _, hs⟩
    exact hs (seqCompact_of_pfa_tower_tight hp ht)

end TopologyByExample.OpenProblems.Conditional.OtherProperties
