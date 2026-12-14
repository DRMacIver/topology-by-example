/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.SubmetrizableCccCard

/-!
# Resolution of `TBE-OP-11026`

Every submetrizable space satisfying the countable chain condition has cardinality at most `𝔠`
(hence at most `2 ^ 𝔠`), refuting `TBE-OP-11026` in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11026

/-- Refutation of `TBE-OP-11026`: every ccc submetrizable space has cardinality at most `2 ^ 𝔠`. -/
theorem not_curated100Frontier11026 : ¬ Curated100Frontier11026 := by
  rintro ⟨X, _, hccc, _, hNotCard⟩
  exact hNotCard (cardinal_le_two_pow_continuum_of_ccc_submetrizable hccc)

end TopologyByExample.OpenProblems.Solutions.TbeOp11026
