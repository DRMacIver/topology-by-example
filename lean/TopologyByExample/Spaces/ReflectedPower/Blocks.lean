/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Orbits
public import TopologyByExample.Spaces.ReflectedPower.Action
public import TopologyByExample.Spaces.TrianglePair.Complex

/-!
# Finite cell structure of the reflected base

The same blocks of pairs of triangles give a finite cell structure
when using the second choice of labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Reflected

open Signature McCord CellGluing
open PairedPlanes (Block Words block block_onto block_rigid block_along)

theorem translate (g : Deck) (r : Words) (x : Block) :
    block ((fstWord g, sndWord g) * r) x = g • block r x :=
  Prod.ext (first.tile_mul _ _ _) (second.tile_mul _ _ _)

theorem base_finite : CompactSpace Base ∧ CWComplexSpace Base := by
  obtain ⟨S, hS, h⟩ := blocks
  let patch (r : S) : C(Block, Base) :=
    ⟨project ∘ block r.val, base_cover.continuous.comp (block r.val).continuous⟩
  have onto (z) : ∃ r x, patch r x = z := by
    obtain ⟨y, rfl⟩ := base_cover.surjective z
    obtain ⟨w, x, rfl⟩ := block_onto y
    obtain ⟨r, hr, g, rfl⟩ := h w
    exact ⟨⟨r, hr⟩, x, (project_eq.mpr ⟨g, (translate g r x).symm⟩).symm⟩
  have := hS.to_subtype
  have := base_t2
  have : CompactSpace Block := compactSpace_realization
  refine ⟨CellGluing.compact patch onto, order_complex patch ?_ ?_ onto⟩
  · intro r s x y he
    obtain ⟨g, hg⟩ := project_eq.mp he.symm
    exact block_rigid ((translate g _ _).trans hg)
  intro r s x y hs he
  obtain ⟨g, hg⟩ := project_eq.mp he.symm
  have hb := block_along hs ((translate g _ _).trans hg)
  exact (project_eq.mpr ⟨g, (translate g _ _).symm.trans hb⟩).symm

end TopologyByExample.TriangleGroups.Reflected
