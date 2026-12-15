/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.StoneCechNotCDH

/-!
# TBE-OP-10208

`βℕ` is compact, sequentially discrete, and not countable dense
homogeneous.

The witness and lemmas are in `TopologyByExample.StoneCechNotCDH`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample TopologyByExample.StoneCechNaturals
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.StoneCechNotCDH

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10208

/-- Resolution of `TBE-OP-10208`: `βℕ` is compact, sequentially discrete, and not countable dense
homogeneous. -/
theorem curated100Frontier10208 : Curated100Frontier10208 := by
  have _ : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  exact ⟨Ultrafilter ℕ, inferInstance, inferInstance,
    SequentiallyDiscreteSpace.of_extremallyDisconnected,
    not_countableDenseHomogeneousSpace_ultrafilter⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10208
