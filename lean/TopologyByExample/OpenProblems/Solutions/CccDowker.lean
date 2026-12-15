/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Solutions.TbeOp0067
import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Transfer

/-!
# Rudin's problem B2 on the countable chain condition

This is a direct corollary of Deklan Webster's separable Dowker space (TBE-OP-0067).
Pick a point of the countable dense set in each member of a disjoint family of nonempty
open sets. These points are distinct, so the family is countable. We use Lucas Wiman's
formalization of this implication in terms of cellularity.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CccDowker

/-- TBE-OP-0746. There exists a Dowker space of countable cellularity in ZFC. -/
theorem proved : PearlTopologyProceedings2.RudinB2CccDowkerSpaceZfc := by
  obtain ⟨X, t, hX, hsep⟩ := SeparableDowker.proved
  exact ⟨X, t, hX, topCellularity_le_aleph0_of_separableSpace X⟩

end TopologyByExample.OpenProblems.Solutions.CccDowker
