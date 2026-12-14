/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.BanachCategory

/-!
# Resolution of `TBE-OP-11023`

By the Banach category theorem (`TopologyByExample.isMeagre_sUnion_open`), every homogeneous
topological space of the second category (`¬ IsMeagre Set.univ`) is a Baire space
(`TopologyByExample.homogeneous_not_isMeagre_univ_baireSpace`). This refutes `TBE-OP-11023` in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11023

/-- Resolution of `TBE-OP-11023`: no homogeneous second-category space fails to be Baire. -/
theorem not_curated100Frontier11023 : ¬ Curated100Frontier11023 := by
  rintro ⟨X, inst, hHom, hSec, hNotBaire⟩
  exact hNotBaire (@homogeneous_not_isMeagre_univ_baireSpace X inst hHom hSec)

end TopologyByExample.OpenProblems.Solutions.TbeOp11023
