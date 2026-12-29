/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Bundle
public import TopologyByExample.Spaces.ReflectedPower.LetterClass
public import TopologyByExample.Spaces.TrianglePair.Cover
public import TopologyByExample.Theorems.FlatBundle.Labels
public import TopologyByExample.Theorems.FlatBundle.Projection
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The intermediate seventeen-sheeted cover

Mark letter two in the labelling used to permute the fibre factors.
Its stabilizer is the fundamental group of the intermediate cover,
so this cover has a class of order three in first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Reflected

open PairedPlanes (Cover)

/-- The cover defined by the stabilizer of the marked letter. -/
abbrev Marked := Quotient (MulAction.orbitRel Letter Cover)

/-- The covering projection retaining the marking. -/
def mark : Cover → Marked := Quotient.mk _

theorem mark_cover : IsQuotientCoveringMap mark Letter where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := continuous_const_smul g.val
  apply_eq_iff_mem_orbit := Quotient.eq
  disjoint u := by
    obtain ⟨S, hs, hd⟩ := base_cover.disjoint u
    exact ⟨S, hs, fun g h ↦ Subtype.ext (hd g.val h)⟩

theorem marked_connected : PathConnectedSpace Marked := by
  have := PairedPlanes.contractible
  exact mark_cover.surjective.pathConnectedSpace mark_cover.continuous

/-- Forget the marking. -/
def markedProjection : C(Marked, Base) :=
  FlatBundle.descend mark_cover ⟨project, base_cover.continuous⟩
    (fun g _ ↦ base_cover.map_smul g.val)

theorem seventeen : IsCoveringMap markedProjection ∧
    ∀ x : Base, Nonempty (Fin 17 ≃ (markedProjection ⁻¹' {x})) := by
  choose t ht using transitive
  exact FlatBundle.sheets base_cover mark_cover ρ 2 mem_letter
    (fun u ↦ FlatBundle.descend_apply mark_cover _ _ u) t
    (fun i ↦ Equiv.Perm.inv_eq_iff_eq.mpr (ht i).symm)

theorem markedClass : ∃ z : SingularHomology ℤ Marked 1, z ≠ 0 ∧ (3 : ℤ) • z = 0 := by
  have := marked_connected
  obtain ⟨x⟩ := marked_connected.nonempty
  obtain ⟨e⟩ := LabelCover.group_of_cover mark_cover PairedPlanes.contractible x
  exact letterClass x e

assert_standard_axioms seventeen
assert_standard_axioms markedClass

end TopologyByExample.TriangleGroups.Reflected
