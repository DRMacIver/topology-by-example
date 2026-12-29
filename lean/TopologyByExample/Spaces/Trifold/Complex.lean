/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Cover
public import TopologyByExample.Spaces.Trifold.Orbits
public import TopologyByExample.Spaces.ReflectedPower.Blocks

/-!
# Finite cell structure on the triple quotient

Subdivide a product of three triangles by the order complex of
the product of three chains. Face identifications preserve the
barycentric data on each open simplex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

open Signature McCord CellGluing

/-- The standard triangulation of a block of three chambers. -/
abbrev Block := Realization ((Fin 3 × Fin 3) × Fin 3)

/-- Embedding a labelled block into the universal cover. -/
def block (r : Words) : C(Block, Cover) :=
  ⟨fun x ↦ (PairedPlanes.block r.1 x.left, second.tile r.2 x.right),
    ((PairedPlanes.block r.1).continuous.comp Realization.continuous_left).prodMk
      ((second.tile r.2).continuous.comp Realization.continuous_right)⟩

theorem block_onto (z : Cover) : ∃ r x, block r x = z := by
  obtain ⟨u, p, hp⟩ := PairedPlanes.block_onto z.1
  obtain ⟨v, q, hq⟩ := second.tile_onto z.2
  obtain ⟨x, hx⟩ := Realization.joint_bijective.surjective (p, q)
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj hx
  exact ⟨(u, v), x, Prod.ext hp hq⟩

theorem translate (g : Total) (r : Words) (x : Block) :
    block (words g * r) x = g • block r x :=
  Prod.ext (Reflected.translate (base g) _ _) (second.tile_mul _ _ _)

theorem block_rigid {r s : Words} {x y : Block} (he : block r x = block s y) : x = y :=
  Realization.joint_bijective.injective
    (Prod.ext (PairedPlanes.block_rigid (congrArg Prod.fst he))
      (second.tile_eq.mp (congrArg Prod.snd he)).1)

theorem block_along {r s : Words} {x y : Block} (h : SameSupport x y)
    (he : block r x = block s x) : block r y = block s y :=
  Prod.ext (PairedPlanes.block_along h.left (congrArg Prod.fst he))
    (second.tile_along h.right (congrArg Prod.snd he))

theorem finite_complex : CompactSpace Space ∧ CWComplexSpace Space := by
  obtain ⟨S, hS, h⟩ := blocks
  let patch (r : S) : C(Block, Space) :=
    ⟨project ∘ block r.val, covering.continuous.comp (block r.val).continuous⟩
  have onto (z) : ∃ r x, patch r x = z := by
    obtain ⟨y, rfl⟩ := covering.surjective z
    obtain ⟨w, x, rfl⟩ := block_onto y
    obtain ⟨r, hr, g, rfl⟩ := h w
    exact ⟨⟨r, hr⟩, x, (project_eq.mpr ⟨g, (translate g r x).symm⟩).symm⟩
  have := hS.to_subtype
  have := t2
  have : CompactSpace Block := compactSpace_realization
  refine ⟨CellGluing.compact patch onto, order_complex patch ?_ ?_ onto⟩
  · intro r s x y he
    obtain ⟨g, hg⟩ := project_eq.mp he.symm
    exact block_rigid ((translate g _ _).trans hg)
  intro r s x y hs he
  obtain ⟨g, hg⟩ := project_eq.mp he.symm
  have hb := block_along hs ((translate g _ _).trans hg)
  exact (project_eq.mpr ⟨g, (translate g _ _).symm.trans hb⟩).symm

theorem compact : CompactSpace Space := finite_complex.1

theorem cw : CWComplexSpace Space := finite_complex.2

end TopologyByExample.TriangleGroups.Trifold
