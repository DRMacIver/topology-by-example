/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.Spaces.AlphaTwoLeadingTree

/-!
# Arhangel'skii's Problem 10.14 in ZFC

The group labelled by nonempty increasing words is countable, regular,
Fréchet and bisequential. Failure of the second α-property rules out
first countability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open TopologyByExample.Alpha.LeadingTree

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-1996. The leading-term topology gives a countable regular
Fréchet paratopological group without a countable local base. -/
public theorem leadingTree :
    RecentProgress2.ArhangelskiiZfcCountableRegularFrechetParatopologicalNonFirstCountable := by
  have := t1
  have := zero_dimensional
  exact ⟨Multiplicative Carrier, inferInstance, inferInstance, inferInstanceAs (Countable Carrier),
    addition, inferInstanceAs (RegularSpace Carrier), t1, frechet, not_first_countable⟩

end TopologyByExample.OpenProblems.Resolved
