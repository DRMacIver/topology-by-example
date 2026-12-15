/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.AntipodalSequences

/-!
# An aspherical space with torsion

Identify antipodes in the space of nonzero real sequences. The punctured product
contracts using the right shift and double covers the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.AntipodalHomotopy

open FrontierMined

/-- The aspherical quotient has fundamental group of order two. -/
theorem op10897 : Curated100Frontier10897 :=
  ⟨AntipodalSequences.Space, inferInstance, AntipodalSequences.aspherical,
    AntipodalSequences.not_torsionFreeFundamentalGroup⟩

end TopologyByExample.OpenProblems.Solutions.AntipodalHomotopy
