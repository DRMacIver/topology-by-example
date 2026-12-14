/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.NoetherianWellFiltered

/-!
# Resolutions of `TBE-OP-11009` and `TBE-OP-11010`

Every Noetherian well-filtered space is quasi-sober, and every Noetherian quasi-sober (in
particular, Noetherian sober) space has finitely many irreducible components each with a generic
point, hence a finite dense subset (so it is separable). This refutes both `TBE-OP-11009` and
`TBE-OP-11010` in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11009And11010

/-- Refutation of `TBE-OP-11009`: every Noetherian sober space is separable. -/
theorem not_curated100Frontier11009 : ¬ Curated100Frontier11009 := by
  rintro ⟨X, _, _, hSob, hNotSep⟩
  have _ : QuasiSober X := hSob.toQuasiSober
  exact hNotSep noetherian_quasiSober_separable

/-- Refutation of `TBE-OP-11010`: every Noetherian well-filtered space is separable. -/
theorem not_curated100Frontier11010 : ¬ Curated100Frontier11010 := by
  rintro ⟨X, _, _, _, hNotSep⟩
  exact hNotSep noetherian_wellFiltered_separable

end TopologyByExample.OpenProblems.Solutions.TbeOp11009And11010
