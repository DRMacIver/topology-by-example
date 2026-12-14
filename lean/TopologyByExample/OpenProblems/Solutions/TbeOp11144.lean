/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.RadialSequentiallyDiscrete

/-!
# Resolution of `TBE-OP-11144`

Every radial, sequentially discrete topological space is countable dense homogeneous
(`TopologyByExample.radial_sequentiallyDiscrete_countableDenseHomogeneous`), since every
countable dense subset must equal `Set.univ`. This refutes `TBE-OP-11144` in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11144

/-- Resolution of `TBE-OP-11144`: no radial sequentially discrete space fails to be countable
dense homogeneous. -/
theorem not_curated100Frontier11144 : ¬ Curated100Frontier11144 := by
  rintro ⟨X, inst, hRad, hSD, hNotCDH⟩
  exact hNotCDH (@radial_sequentiallyDiscrete_countableDenseHomogeneous X inst hRad hSD)

end TopologyByExample.OpenProblems.Solutions.TbeOp11144
