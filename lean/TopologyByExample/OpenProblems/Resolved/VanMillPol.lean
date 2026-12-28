/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.OpenProblems.PolishProfiles
import TopologyByExample.OpenProblems.Resolved.RswSection
import all TopologyByExample.OpenProblems.Resolved.PolishDispersionTree

/-!
# Polish spaces between countable and strong infinite dimension

Jan van Mill and Roman Pol, *A complete C-space whose square is strongly
infinite-dimensional*, Israel J. Math. 154 (2006), 209–220, Example 1.1
and Section 3, give a hereditarily disconnected example. Here we use
that construction for weak infinite dimension directly, without a
claim about the square or the stronger C-space property.

In the terminology of the paper, hereditary disconnectedness is the
library's `TotallyDisconnectedSpace`. We can therefore apply Deklan
Webster's dispersion tree to obtain the additional profile in TBE-OP-6548.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.VanMillPol


open PolishSpaces FrontierMined PolishProfiles

/-- TBE-OP-11615. Hereditary disconnectedness suffices for punctiformity. -/
theorem op11615 : PolishObstructionRowMUA11615 := by
  obtain ⟨X, t, hp, _, ht, hn, hw⟩ := seed
  exact ⟨X, t, inferInstance, inferInstance, totallyDisconnected_punctiform, hn, hw⟩

/-- TBE-OP-6548. Apply the rigid tree, its doubling and the fan extension. -/
theorem op6548 : PolishProfile1001110000011000001000000000001 :=
  PolishTree.op6559.mp (PolishTree.rigid_fpp seed)

end TopologyByExample.OpenProblems.Resolved.VanMillPol
