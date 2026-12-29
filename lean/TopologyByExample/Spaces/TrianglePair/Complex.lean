/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TrianglePair.Tiles

/-!
# A finite CW structure from pairs of triangles

Triangulate a product of chambers by taking the order complex of a
product of two three-element chains. Two labelled copies identified
at one point of an open simplex agree throughout that simplex. A
finite transversal therefore gives a finite gluing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PairedPlanes

open Set McCord CellGluing Signature Letters

/-- The order triangulation of the product of two triangles. -/
abbrev Block := Realization (Fin 3 × Fin 3)

/-- Labels for the translated blocks on the covering space. -/
abbrev Words := first.W × second.W

/-- The labelled block upstairs. -/
def block (r : Words) : C(Block, Cover) :=
  ⟨fun x ↦ (first.tile r.1 x.left, second.tile r.2 x.right),
    ((first.tile r.1).continuous.comp Realization.continuous_left).prodMk
      ((second.tile r.2).continuous.comp Realization.continuous_right)⟩

theorem block_onto (z : Cover) : ∃ r x, block r x = z := by
  obtain ⟨u, p, hp⟩ := first.tile_onto z.1
  obtain ⟨v, q, hq⟩ := second.tile_onto z.2
  obtain ⟨x, hx⟩ := Realization.joint_bijective.surjective (p, q)
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj hx
  exact ⟨(u, v), x, Prod.ext hp hq⟩

theorem block_smul (g : Gamma) (r : Words) (x : Block) :
    block ((one g, two g) * r) x = g • block r x :=
  Prod.ext (first.tile_mul _ _ _) (second.tile_mul _ _ _)

theorem block_rigid {r s : Words} {x y : Block} (he : block r x = block s y) : x = y :=
  Realization.joint_bijective.injective
    (Prod.ext (first.tile_eq.mp (congrArg Prod.fst he)).1
      (second.tile_eq.mp (congrArg Prod.snd he)).1)

theorem block_along {r s : Words} {x y : Block} (h : SameSupport x y)
    (he : block r x = block s x) : block r y = block s y :=
  Prod.ext (first.tile_along h.left (congrArg Prod.fst he))
    (second.tile_along h.right (congrArg Prod.snd he))

/-- The image of a labelled block downstairs. -/
def patch (r : Words) : C(Block, Space) := ⟨project ∘ block r,
  covering.continuous.comp (block r).continuous⟩

theorem patch_onto {S : Set Words}
    (ht : ∀ w, ∃ x ∈ S, ∃ g : Gamma, (one g, two g) * x = w)
    (z : Space) : ∃ r : S, ∃ x, patch r.val x = z := by
  obtain ⟨y, rfl⟩ := covering.surjective z
  obtain ⟨w, x, rfl⟩ := block_onto y
  obtain ⟨r, hr, g, rfl⟩ := ht w
  exact ⟨⟨r, hr⟩, x, (project_eq.mpr ⟨g, (block_smul _ _ _).symm⟩).symm⟩

theorem patch_rigid {r s : Words} {x y : Block} (he : patch r x = patch s y) : x = y := by
  obtain ⟨g, hg⟩ := project_eq.mp he.symm
  exact block_rigid ((block_smul _ _ _).trans hg)

theorem patch_along {r s : Words} {x y : Block} (h : SameSupport x y)
    (he : patch r x = patch s x) : patch r y = patch s y := by
  obtain ⟨g, hg⟩ := project_eq.mp he.symm
  have hb := block_along h ((block_smul g r x).trans hg)
  exact (project_eq.mpr ⟨g, (block_smul g r y).symm.trans hb⟩).symm

theorem compact : CompactSpace Space := by
  obtain ⟨S, hS, ht⟩ := transversal
  have := hS.to_subtype
  have : CompactSpace Block := compactSpace_realization
  exact CellGluing.compact (fun s : S ↦ patch s.val) (patch_onto ht)

theorem cw : CWComplexSpace Space := by
  obtain ⟨S, hS, ht⟩ := transversal
  have := hS.to_subtype
  have := t2
  exact order_complex (fun s : S ↦ patch s.val) (fun _ _ _ _ ↦ patch_rigid)
    (fun _ _ _ _ ↦ patch_along) (patch_onto ht)

end TopologyByExample.TriangleGroups.PairedPlanes
