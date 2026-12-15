/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.StoneCechNotCDH
import TopologyByExample.Theorems.Disconnectedness

/-!
# A locally relatively compact example from the Stone–Čech compactification

Use the same witness as for TBE-OP-10208 and Deklan Webster's proof that it
fails countable dense homogeneity. The whole space is a compact open
neighbourhood of each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.StoneCechLocal

open FrontierMined

/-- The space βℕ is locally relatively compact and sequentially discrete but fails CDH. -/
theorem op10886 : Curated100Frontier10886 :=
  (by
    have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
    exact ⟨Ultrafilter ℕ, inferInstance, ⟨fun _ ↦ ⟨Set.univ, isOpen_univ, trivial,
      by rw [closure_univ]; exact isCompact_univ⟩⟩,
      SequentiallyDiscreteSpace.of_extremallyDisconnected,
      StoneCechNotCDH.not_countableDenseHomogeneousSpace_ultrafilter⟩)

end TopologyByExample.OpenProblems.Solutions.StoneCechLocal
