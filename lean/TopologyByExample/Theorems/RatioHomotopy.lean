/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RatioCover
public import TopologyByExample.Theorems.QuotientWeakCover
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.RatioContraction

/-!
# Homotopy groups of orbits of block words with bounded ratios

Every sphere map to the total space factors through its compact image and
therefore contracts. Passing to the quotient leaves the higher homotopy
groups trivial and gives the label group as fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.RatioBlocks

variable {G : Type*} [Group G] [Countable G]

/-- Paths between block words project to paths between orbits. -/
theorem pathConnected : PathConnectedSpace (Space G) :=
  (homotopy_of_quotient_cover quotient_covering nullhomotopic).1

/-- Any two orbits are joined by a path. -/
theorem path_connected : PathPreconnectedSpace (Space G) := ⟨pathConnected.joined⟩

/-- The covering induces isomorphisms on all higher homotopy groups. -/
theorem aspherical : AsphericalSpace (Space G) :=
  (homotopy_of_quotient_cover quotient_covering nullhomotopic).2.1

/-- The endpoint of a lifted loop determines a translation, with inversion
accounting for the order of composition. -/
theorem fundamentalGroup (x : Space G) : Nonempty (FundamentalGroup (Space G) x ≃* G) :=
  (homotopy_of_quotient_cover quotient_covering nullhomotopic).2.2 x

end TopologyByExample.RatioBlocks
