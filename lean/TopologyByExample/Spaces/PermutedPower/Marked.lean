/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TrianglePair.Cover
public import TopologyByExample.Theorems.TriangleGroups.Permutation

/-!
# The intermediate cover obtained by marking a letter

Quotienting by the stabilizer of letter one gives a cover of the
triangle manifold. Its fundamental group is the stabilizer itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

local notation "U" => PairedPlanes.Cover

/-- The quotient of the universal cover by the stabilizer of one. -/
abbrev Marked := Quotient (MulAction.orbitRel K U)

/-- The quotient projection to the space of marked lifts. -/
def mark : U → Marked := Quotient.mk _

theorem mark_cover : IsQuotientCoveringMap mark K where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := continuous_const_smul g.val
  apply_eq_iff_mem_orbit := Quotient.eq
  disjoint u := by
    obtain ⟨S, hs, hd⟩ := PairedPlanes.covering.disjoint u
    exact ⟨S, hs, fun g h ↦ Subtype.ext (hd g.val h)⟩

theorem marked_connected : PathConnectedSpace Marked := by
  have := PairedPlanes.contractible
  exact mark_cover.surjective.pathConnectedSpace mark_cover.continuous

/-- The stabilizer is the fundamental group of the corresponding
intermediate cover. -/
def markedGroup (x : Marked) : K ≃* FundamentalGroup Marked x :=
  (LabelCover.group_of_cover mark_cover PairedPlanes.contractible x).some

end TopologyByExample.TriangleGroups.PermutedPower
