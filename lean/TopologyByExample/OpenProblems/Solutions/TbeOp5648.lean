/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.Spaces.KnasterNonUrysohnBouquet

/-!
# TBE-OP-5648: Knaster–Kuratowski bouquet over `NonUrysohn` is not countably compact

`KnasterNonUrysohnBouquet` is `KnasterDowkerBouquet NonUrysohn`. Since `NonUrysohn` is nonempty
and $T_1$, `KnasterKuratowskiFan` embeds as a closed subspace of `KnasterNonUrysohnBouquet`,
ruling out countable compactness. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5648

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5648: `KnasterNonUrysohnBouquet` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchKnasterNonUrysohnBouquetHasCountablyCompact := by
  have : Nonempty NonUrysohn := ⟨NonUrysohn.pole false⟩
  exact knasterDowkerBouquet_not_countablyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5648
