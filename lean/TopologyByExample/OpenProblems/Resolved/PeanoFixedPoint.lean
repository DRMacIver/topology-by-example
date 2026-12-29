/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DoubledBall
import TopologyByExample.OpenProblems.Resolved.FrontierMinedPolish

/-!
# A contractible Peano continuum without the fixed-point property

Apply the double construction to Kinoshita's compactum, formalised by Lucas Wiman for
TBE-OP-5386. Deklan Webster stated it as a subspace of three-space, the form used here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.DoubledBall

/-- The double along Kinoshita's example satisfies all five requirements of TBE-OP-11598. -/
public theorem op11598 : FrontierMined.PolishObstructionRowMUA11598 := by
  obtain ⟨_, hs, hc, hf⟩ := Solutions.TbeOp5386.exists_subspace
  exact of_compactum hs hc hf

end TopologyByExample.OpenProblems.Resolved.DoubledBall
