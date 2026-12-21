/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LabelCover
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Algebra.Group.Equiv.Opposite

/-!
# Homotopy groups of the orbit space of labelled sequences

The contractible space of labelled sequences covers its orbit space.
The higher homotopy groups therefore vanish. Lifting loops and composing
with inversion identifies the fundamental group with the label group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.LabelCover

variable {G : Type*} [Group G]

section Covers

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [MulAction G X]
  {p : X → Y} (hp : IsQuotientCoveringMap p G) (hc : ContractibleSpace X)

include hp hc

/-- Higher homotopy groups agree with those of the contractible covering space. -/
theorem aspherical_of_cover : AsphericalSpace Y := by
  have : AsphericalSpace X := CWComplexes.contractible_aspherical
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical hp.isCoveringMap hp.surjective

/-- The action on lifts identifies the acting group with the opposite of the
fundamental group. Inversion removes the opposite. -/
theorem group_of_cover (x : Y) : Nonempty (G ≃* FundamentalGroup Y x) := by
  have : SimplyConnectedSpace X := CWComplexes.contractible_simplyConnected
  obtain ⟨v, hv⟩ := hp.surjective x
  exact ⟨(MulEquiv.inv' G).trans (hp.fundamentalGroupEquiv (x := x) ⟨v, hv⟩).symm⟩

end Covers

/-- The sequence labelled by the identity at each even index gives an orbit. -/
theorem nonempty : Nonempty (Space G) := ⟨project (first G)⟩

/-- Projection from the contractible total space gives path connectedness. -/
theorem pathConnected : PathConnectedSpace (Space G) := by
  have : ContractibleSpace (Total G) := contractible
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

/-- Any two orbits can be joined by a path. -/
theorem path_connected : PathPreconnectedSpace (Space G) := ⟨pathConnected.joined⟩

/-- Higher homotopy groups vanish since they agree with those of the cover. -/
theorem aspherical : AsphericalSpace (Space G) :=
  aspherical_of_cover quotient_covering contractible

/-- Inversion identifies the label group with the opposite group arising
from the action on lifts of loops. -/
theorem fundamentalGroup (x : Space G) :
    Nonempty (G ≃* FundamentalGroup (Space G) x) :=
  group_of_cover quotient_covering contractible x

/-- A nonidentity involution gives an element of order two in the fundamental group. -/
theorem not_torsionFreeFundamentalGroup {g : G} (hg : g ≠ 1) (hs : g ^ 2 = 1) :
    ¬TorsionFreeFundamentalGroupSpace (Space G) := by
  intro h
  obtain ⟨e⟩ := fundamentalGroup (project (first G))
  apply hg
  apply e.injective
  rw [map_one]
  apply h.out _ _ 2 (by decide)
  rw [← map_pow, hs, map_one]

end TopologyByExample.LabelCover
