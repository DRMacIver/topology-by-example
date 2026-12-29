/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Complex
public import TopologyByExample.Spaces.ReflectedPower.Motion
public import TopologyByExample.Theorems.FlatBundle.Projection
public import TopologyByExample.Theorems.Consolidated.LefschetzPart02
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Retraction onto the first two coordinates

Repeating the second coordinate gives a section of the projection.
Thus the free motion on the base gives a fixed-point-free self-map
of the triple quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

open Reflected (Base base_cover)

/-- Forget the third triangle plane. -/
def projection : C(Space, Base) :=
  FlatBundle.descend covering
    ⟨Reflected.project ∘ Prod.fst, base_cover.continuous.comp continuous_fst⟩
    (fun g _ ↦ base_cover.map_smul (base g))

/-- Repeat the second triangle plane. -/
def diagonal : C(Base, Space) :=
  FlatBundle.descend base_cover
    ⟨fun z ↦ project (z, z.2), covering.continuous.comp (continuous_id.prodMk continuous_snd)⟩
    (fun g z ↦ covering.map_smul (sectionMap g) (e := (z, z.2)))

theorem projection_diagonal (x : Base) : projection (diagonal x) = x := by
  obtain ⟨y, rfl⟩ := base_cover.surjective x
  have h : diagonal (Reflected.project y) = project (y, y.2) := FlatBundle.descend_apply _ _ _ y
  rw [h]
  exact FlatBundle.descend_apply _ _ _ (y, y.2)

theorem not_fpp : ¬FixedPointProperty Space := by
  intro h
  obtain ⟨f, hf⟩ := Reflected.reflected_motion
  let g := diagonal.comp (f.toContinuousMap.comp projection)
  obtain ⟨x, hx⟩ := h.out g g.continuous
  exact hf (projection x) ((projection_diagonal _).symm.trans (congrArg projection hx))

theorem nontrivial : Nontrivial Space := by
  rw [← not_subsingleton_iff_nontrivial]
  intro h
  obtain ⟨x⟩ := nonempty
  exact not_fpp ⟨fun f _ ↦ ⟨x, Subsingleton.elim (f x) x⟩⟩

assert_standard_axioms not_fpp
assert_standard_axioms nontrivial

end TopologyByExample.TriangleGroups.Trifold
