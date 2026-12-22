/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.NovakLevels

/-!
# An anticompact countably compact space that is not Baire (TBE-OP-10547)

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.NovakLevels

namespace TopologyByExample.OpenProblems.Solutions.NovakLevels

/-- TBE-OP-10547: some anticompact countably compact space is not a Baire space. -/
theorem curated100Frontier10547 : FrontierMined.Curated100Frontier10547 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.NovakLevels
