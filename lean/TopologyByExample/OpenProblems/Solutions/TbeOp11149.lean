/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.HomogeneousNoetherian

/-!
# Resolution of `TBE-OP-11149`

Every homogeneous Noetherian topological space is extremally disconnected
(`TopologyByExample.homogeneous_noetherian_extremallyDisconnected`), refuting `TBE-OP-11149` in
ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11149

/-- Resolution of `TBE-OP-11149`: no homogeneous Noetherian space fails to be extremally
disconnected. -/
theorem not_curated100Frontier11149 : ¬ Curated100Frontier11149 := by
  rintro ⟨X, inst, hHom, hNoeth, hNotED⟩
  exact hNotED (@homogeneous_noetherian_extremallyDisconnected X inst hHom hNoeth)

end TopologyByExample.OpenProblems.Solutions.TbeOp11149
