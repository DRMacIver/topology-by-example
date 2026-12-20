/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeLayout
public import TopologyByExample.Spaces.EscapingStripCoherent
public import TopologyByExample.Spaces.EscapingStripSelection

/-!
# Descending strip with forbidden heights

Under diamond we obtain a core-compact k₁-space satisfying the k-Rothberger
property in which no point has a compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Escaping

open OrdinalCombinatorics

/-- The auxiliary space with its compact neighbourhoods, escaping sets and
forbidden heights, chosen under diamond. -/
def auxiliary (h : Diamond) : Base := Classical.choice (Base.exists_base h)

/-- The strip over the cocompact topology with one forbidden height in each fibre. -/
abbrev Space (h : Diamond) := (auxiliary h).Strip

end TopologyByExample.Escaping
