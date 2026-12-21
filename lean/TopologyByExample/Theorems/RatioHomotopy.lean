/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RatioCover
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.RatioContraction
import TopologyByExample.Theorems.UpperHomotopy
import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Algebra.Group.Equiv.Opposite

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

private theorem total_homotopy :
    PathConnectedSpace (Total G) ∧ SimplyConnectedSpace (Total G) ∧ AsphericalSpace (Total G) :=
  homotopy_of_null_inclusions nullhomotopic

/-- Paths between block words project to paths between orbits. -/
theorem pathConnected : PathConnectedSpace (Space G) := by
  have := (total_homotopy (G := G)).1
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

/-- Any two orbits are joined by a path. -/
theorem path_connected : PathPreconnectedSpace (Space G) := ⟨pathConnected.joined⟩

/-- The covering induces isomorphisms on all higher homotopy groups. -/
theorem aspherical : AsphericalSpace (Space G) := by
  have := (total_homotopy (G := G)).2.2
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical
    quotient_covering.isCoveringMap quotient_covering.surjective

/-- The endpoint of a lifted loop determines a translation, with inversion
accounting for the order of composition. -/
theorem fundamentalGroup (x : Space G) : Nonempty (FundamentalGroup (Space G) x ≃* G) := by
  have := (total_homotopy (G := G)).2.1
  obtain ⟨y, hy⟩ := quotient_covering.surjective x
  let e := quotient_covering.fundamentalGroupEquiv (x := x) ⟨y, hy⟩
  exact ⟨e.trans (MulEquiv.inv' G).symm⟩

end TopologyByExample.RatioBlocks
