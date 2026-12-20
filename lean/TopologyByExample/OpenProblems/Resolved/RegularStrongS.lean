/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.Resolved.OnePointStrongS

/-!
# A regular hereditarily separable nonnormal space under CH

The completely regular example for TBE-OP-7982 also gives the regular example.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RegularStrongS

/-- The positive consistency direction of TBE-OP-8443. -/
public theorem op8443 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    FrontierMined.Curated100Frontier8443 := by
  obtain ⟨X, t, hc, hs, hn⟩ := OnePointStrongS.op7982 ch
  exact ⟨X, t, hs, inferInstance, hn⟩

end TopologyByExample.OpenProblems.Resolved.RegularStrongS
