/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.HyperconnectedDispersion

/-!
# Resolution of `TBE-OP-11079`

Every hyperconnected (`PreirreducibleSpace`) space with a countable dispersion set is separable,
refuting `TBE-OP-11079` in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11079

/-- Refutation of `TBE-OP-11079`: every hyperconnected space with a countable dispersion set is
separable. -/
theorem not_curated100Frontier11079 : ¬ Curated100Frontier11079 := by
  rintro ⟨X, _, hDisp, _, hNotSep⟩
  exact hNotSep (separable_of_preirreducible_hasCountableDispersionSet hDisp)

end TopologyByExample.OpenProblems.Solutions.TbeOp11079
