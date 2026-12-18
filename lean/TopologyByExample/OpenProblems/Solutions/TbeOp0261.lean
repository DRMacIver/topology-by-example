/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Solutions.TbeOp0261.Eub
public import TopologyByExample.OpenProblems.Solutions.TbeOp0261.Scale
public import TopologyByExample.OpenProblems.Solutions.TbeOp0261.Lindelof
public import TopologyByExample.OpenProblems.Solutions.TbeOp0261.Space

/-!
# Refutation of TBE-OP-0261 (Arhangel'skii's regular discretely Lindelöf problem)

This file combines the scale construction (`Eub`, `Scale`) and the space construction
(`Lindelof`, `Space`) to refute `ArhangelskiiRegularDiscretelyLindelofIsLindelof` in ZFC,
formalising Theorem 1.1 of G. Fernandes, R. M. Mezabarba and V. de Oliveira Rodrigues
(*A discretely Lindelöf space which is not Lindelöf*, arXiv:2612.22947, 14 Dec 2026) at the
strong-limit singular cardinal `ℶ_ω`.

This file was written by Gemini 4 Neon (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0261

open TopologyByExample.OpenProblems.Opit2Ch18To37

/-- There exists in ZFC a regular `T₁` discretely Lindelöf space that is not Lindelöf, refuting
Arhangel'skii's question (`TBE-OP-0261`). -/
theorem disproved : ¬ ArhangelskiiRegularDiscretelyLindelofIsLindelof := by
  intro h
  obtain ⟨X, tX, hReg, hT1, hDL, hNotL⟩ :=
    exists_counterexample_of (nonempty_scaleData eubTheorem) (fun S _ hδ => S.isLindelof_HS hδ)
  exact hNotL (h X hReg hT1 hDL)

end TopologyByExample.OpenProblems.Solutions.TbeOp0261
