/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Spaces.RankedPDiagonal

/-!
# The Martínez questions for regular and arbitrary T₁ P-spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions

open TopologyByExample.OpenProblems.QagtPartQ2

/-- TBE-OP-1287. Under CH, the sparse space of ranked supports is a
T₁ P-space of Lindelöf degree at most ℵ₁ without the D property. -/
theorem rankedP1287 (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬MartinezOmegaOneLindelofPSpaceIsD := by
  intro h
  exact RankedP.not_d_sparse Unit (h _ inferInstance (fun U ↦ PSpace.isOpen_iInter U)
    ((RankedP.sparse_degree_le Unit).trans_eq hc))

/-- TBE-OP-1719. The same counterexample under CH is completely regular. -/
theorem rankedP1719 (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬MartinezRegularOmegaOneLindelofPSpaceIsD := by
  intro h
  have : T35Space (RankedP.Space Unit .sparse) := RankedP.tychonoff
  exact RankedP.not_d_sparse Unit (h _ inferInstance inferInstance
    (fun U ↦ PSpace.isOpen_iInter U) ((RankedP.sparse_degree_le Unit).trans_eq hc))

end TopologyByExample.OpenProblems.Solutions
