/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Pieces

/-!
# Local generic points at marked sites

The row space without attachments sits as an open subspace of a larger space.
Each new point lies in the closure of its site, and sending it there defines
a continuous retraction. There may be arbitrarily many new points over each site.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.CoreCube

/-- The space consisting of the base and its rows alone. -/
abbrev Bare (A : Design) := Space A Empty Empty

/-- A local attachment to a row space, supported on marked sites.
The topology on and between the added fibres is unrestricted beyond these conditions. -/
structure SiteExtension (A : Design) (Y : Type) [TopologicalSpace Y] where
  /-- Inclusion of the space before attaching. -/
  i : Bare A → Y
  /-- Projection onto the space before attaching. -/
  r : Y → Bare A
  /-- The original space is open. -/
  emb : IsOpenEmbedding i
  /-- The projection is continuous. -/
  cont : Continuous r
  /-- It is a retraction. -/
  left : LeftInverse r i
  /-- Every new point belongs to the closure of its site. -/
  gen : ∀ y, i (r y) ⤳ y
  /-- The designated sites. -/
  sites : Set A.D
  /-- New points are attached at these sites. -/
  over : ∀ y ∉ range i, ∃ d ∈ sites, r y = Space.base d.val

namespace SiteExtension

open Space

variable {A : Design} {Y : Type} [TopologicalSpace Y] (L : SiteExtension A Y)

/-- The projection all the way to the original base. -/
abbrev proj : Y → A.B := foot ∘ L.r

/-- The inclusion of the original base. -/
abbrev sectionMap : A.B → Y := L.i ∘ base

theorem continuous_proj : Continuous L.proj := continuous_foot.comp L.cont

theorem continuous_sectionMap : Continuous L.sectionMap :=
  L.emb.continuous.comp continuous_base

theorem left_proj : LeftInverse L.proj L.sectionMap :=
  fun b ↦ congrArg foot (L.left (base b))

theorem specializes_proj (y : Y) : L.sectionMap (L.proj y) ⤳ y :=
  ((foot_specializes (L.r y)).map L.emb.continuous).trans (L.gen y)

theorem dense : DenseRange L.i :=
  fun y ↦ (L.gen y).mem_closed isClosed_closure (subset_closure (mem_range_self _))

theorem row_unique {y : Y} {s : A.Index} {n : Option ℕ} (h : L.r y = row s n) :
    y = L.i (row s n) := by
  by_cases hy : y ∈ range L.i
  · obtain ⟨x, rfl⟩ := hy
    exact congrArg L.i ((L.left x).symm.trans h)
  · obtain ⟨_, _, he⟩ := L.over y hy
    cases he.symm.trans h

end SiteExtension

end TopologyByExample.CoreCube
