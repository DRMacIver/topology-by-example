/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutedPower.Marked
public import TopologyByExample.Theorems.FlatBundle.Projection
public import TopologyByExample.Theorems.FlatBundle.Labels
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The seventeen sheets of the intermediate cover

Quotienting by the stabilizer of letter one gives a cover of the
triangle manifold. Over a fixed lift of a point, the inverse image of
one under the permutation label distinguishes the seventeen sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

open Letters (Gamma)

local notation "U" => PairedPlanes.Cover
local notation "M" => PairedPlanes.Space

/-- Forget the marking. -/
def markedProjection : C(Marked, M) :=
  FlatBundle.descend mark_cover ⟨PairedPlanes.project, PairedPlanes.covering.continuous⟩
    (fun g _ ↦ PairedPlanes.covering.map_smul g.val)

theorem markedProjection_mark (u : U) : markedProjection (mark u) = PairedPlanes.project u :=
  FlatBundle.descend_apply mark_cover _ _ u

/-- Choose a permutation label taking a specified letter to one. -/
def relabel (i : Fin 17) : Gamma := (transitive i).choose

theorem relabel_inv (i : Fin 17) : (ρ (relabel i))⁻¹ 1 = i :=
  Equiv.Perm.inv_eq_iff_eq.mpr (transitive i).choose_spec.symm

theorem mark_relabel (i : Fin 17) (g : Gamma) (u : U) :
    mark (relabel i • g • u) = mark (relabel ((ρ g)⁻¹ i) • u) := by
  rw [← mul_smul, FlatBundle.sameSheet PairedPlanes.covering mark_cover ρ 1 mem_K,
    map_mul, mul_inv_rev, Equiv.Perm.mul_apply, relabel_inv, relabel_inv]

theorem mark_one (u : U) : mark (relabel 1 • u) = mark u :=
  mark_cover.map_smul ⟨relabel 1, (transitive 1).choose_spec⟩

/-- The map forgetting the marking is a seventeen-sheeted cover. -/
theorem seventeen : IsCoveringMap markedProjection ∧
    ∀ x : M, Nonempty (Fin 17 ≃ (markedProjection ⁻¹' {x})) :=
  FlatBundle.sheets PairedPlanes.covering mark_cover ρ 1 mem_K
    markedProjection_mark relabel relabel_inv

assert_standard_axioms seventeen

end TopologyByExample.TriangleGroups.PermutedPower
