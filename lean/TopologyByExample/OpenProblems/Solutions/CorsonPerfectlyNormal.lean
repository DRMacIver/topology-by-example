/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Nonseparable
public import TopologyByExample.Theorems.CorsonPerfectlyNormal

/-!
# TBE-OP-6914: a perfectly normal Corson compact space that is not second countable

The catalogue asks whether there is a Corson compact space that is perfectly normal and not
second countable. The question is equivalent to the existence of a nonseparable perfectly normal
compact Hausdorff space (TBE-OP-4945):

* a separable Corson compact space is metrizable, hence second countable;
* a nonseparable perfectly normal compact Hausdorff space yields a perfectly normal Corson
  compact space that is not second countable
  (`CorsonPerfectlyNormal.exists_corsonCompact_perfectlyNormal_of_not_separable`).

The independence certificate for TBE-OP-4945 therefore transfers.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.CorsonPerfectlyNormal

open TopologyByExample.Forcing FrontierMined TopologicalSpace
open TopologyByExample.CorsonPerfectlyNormal

/-- TBE-OP-6914 is equivalent to TBE-OP-4945. -/
theorem op6914_iff_op4945 :
    Curated100Frontier6914 ↔ CompactHausdorffFrontierNotSeparablePerfectlyNormal := by
  constructor
  · rintro ⟨X, _, hX, hp, hs⟩
    exact ⟨X, inferInstance, hX.out.1, hX.out.2.1, hp,
      not_separableSpace_of_corsonCompact hs⟩
  · rintro ⟨K, _, _, _, _, hK⟩
    exact exists_corsonCompact_perfectlyNormal_of_not_separable hK

/-- TBE-OP-6914 is independent of ZFC. -/
def independent6914 : IndependentOfZFC Curated100Frontier6914 :=
  PerfectNormal.independent4945.congr op6914_iff_op4945.symm

end TopologyByExample.OpenProblems.Solutions.CorsonPerfectlyNormal
