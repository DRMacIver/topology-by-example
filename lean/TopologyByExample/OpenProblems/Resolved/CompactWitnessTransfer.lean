/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Resolved.CompactTotallyDisconnectedNotBaire

/-!
# Reusing the compact witness for TBE-OP-9988

The compactness of Deklan Webster's doubled Cantor example gives both
σ-compactness and weak local compactness without a Hausdorff hypothesis.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample.OpenProblems.Resolved.CompactWitnessTransfer

/-- The compact witness also answers TBE-OP-10878 with the same two other properties. -/
public theorem op10878 : FrontierMined.Curated100Frontier10878 := by
  obtain ⟨X, t, hc, hd, hb⟩ := Solutions.compactTotallyDisconnectedNotBaire
  exact ⟨X, t, ⟨inferInstance, inferInstance⟩, hd, hb⟩

end TopologyByExample.OpenProblems.Resolved.CompactWitnessTransfer
