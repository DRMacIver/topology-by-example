/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KuleszaComposition
public import TopologyByExample.OpenProblems.CompactOpenQuestions

/-!
# TBE-OP-5998

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5998

/-- Kulesza's space fails the compact-open group condition. -/
theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupKuleszaSpace :=
  Kulesza.not_compactOpen

end TopologyByExample.OpenProblems.Solutions.TbeOp5998
