/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Spaces.InitialRowsLong

/-!
# Semiregular spaces with small spread and large density

Take partial rows on an ordinal of cofinality above the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PartialRows

open InitialRows

/-- TBE-OP-11358. Under CH a semiregular space of countable spread can have
density greater than the continuum. -/
theorem triple477 (ch : continuum.{0} = ℵ₁) : FrontierMined.RankedTriple0477 := by
  have := long_hereditary ch
  exact ⟨Point (longRows ch), inferInstance, countable_spread,
    not_small_density (long_dense ch) long_cof, semiregular (long_dense ch)⟩

end TopologyByExample.OpenProblems.Resolved.PartialRows
