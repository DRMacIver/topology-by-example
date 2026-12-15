/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.DispersionHomotopy

/-!
# The homotopy groups of biconnected spaces

Every path component of a biconnected space contracts. All positive homotopy
groups therefore vanish at every basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.BiconnectedHomotopy

open FrontierMined

/-- A biconnected space has torsion-free fundamental groups. -/
theorem op9737 : ¬Curated100Frontier9737 := by
  rintro ⟨X, _, _, hn⟩
  exact hn BiconnectedSpace.torsionFreeFundamentalGroup

/-- A biconnected space is aspherical. -/
theorem op9739 : ¬Curated100Frontier9739 := by
  rintro ⟨X, _, _, hn⟩
  exact hn BiconnectedSpace.aspherical

/-- A biconnected space has abelian fundamental groups. -/
theorem op10186 : ¬Curated100Frontier10186 := by
  rintro ⟨X, _, _, hn⟩
  exact hn BiconnectedSpace.abelianFundamentalGroup

end TopologyByExample.OpenProblems.Solutions.BiconnectedHomotopy
