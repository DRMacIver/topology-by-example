/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterLevelsGDelta

/-!
# Size of the ultrafilter tower

The cardinal bound on the remainder already applies to the full space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UltrafilterLevels

/-- The tower exceeds the cardinality of the power set of the reals. -/
theorem large_cardinality : ¬ #Space ≤ 2 ^ 𝔠 :=
  (remainder_large.trans_le (Cardinal.mk_set_le remainder)).not_ge

end TopologyByExample.UltrafilterLevels
