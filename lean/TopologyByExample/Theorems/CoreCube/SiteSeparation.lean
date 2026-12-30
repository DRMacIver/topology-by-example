/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.SiteLeaves
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.CoreCube.SiteOriginal

/-!
# Two closed points with no disjoint neighbourhoods

The terminal points of the first two rows over one site stay closed
and discrete after arbitrary attachment to the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CoreCube

namespace SiteExtension

variable {A : Design} {Y : Type} [TopologicalSpace Y] (L : SiteExtension A Y)

include L

/-- The site specializes to both points of a closed discrete pair.
Symmetry of specialization would identify the pair. -/
theorem not_r0 : ¬R0Space Y := by
  intro _
  obtain ⟨x, y, hne, hx, hy, hc, hd⟩ := L.terminal_pair
  have hyc : IsClosed ({y} : Set Y) :=
    isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr (mem_insert_of_mem _ rfl)) hd hc
  exact hne ((hy.symm.trans hx).mem_closed hyc rfl)

/-- The closed discrete terminal pair has no disjoint open expansion. -/
theorem not_collectionwiseHausdorff : ¬CollectionwiseHausdorffSpace Y := by
  intro h
  obtain ⟨x, y, hne, hx, hy, hc, hd⟩ := L.terminal_pair
  let i : ({x, y} : Set Y) := ⟨x, mem_insert _ _⟩
  let j : ({x, y} : Set Y) := ⟨y, mem_insert_of_mem _ rfl⟩
  obtain ⟨U, ho, hm, hdis⟩ := h.expand _ hc hd
  exact disjoint_left.mp (hdis (show i ≠ j from fun e ↦ hne (congrArg Subtype.val e)))
    (hx.mem_open (ho i) (hm i)) (hy.mem_open (ho j) (hm j))

/-- The closed singletons in the terminal pair cannot be separated. -/
theorem not_pseudonormal : ¬PseudonormalSpace Y := by
  intro h
  obtain ⟨x, y, hne, hx, hy, hc, hd⟩ := L.terminal_pair
  have hc₁ : IsClosed ({x} : Set Y) :=
    isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr (mem_insert _ _)) hd hc
  have hc₂ : IsClosed ({y} : Set Y) :=
    isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr (mem_insert_of_mem _ rfl)) hd hc
  obtain ⟨U, V, hu, hv, hm, hn, hdis⟩ :=
    h.out (countable_singleton x) hc₁ hc₂ (disjoint_singleton_left.mpr hne)
  exact disjoint_left.mp hdis (hx.mem_open hu (hm rfl)) (hy.mem_open hv (hn rfl))

end SiteExtension

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- In particular, two attachments cannot give collectionwise Hausdorffness. -/
theorem not_collectionwiseHausdorff : ¬CollectionwiseHausdorffSpace (Space A S T) :=
  SiteExtension.not_collectionwiseHausdorff asSiteExtension

/-- In particular, two attachments cannot give pseudonormality. -/
theorem not_pseudonormal : ¬PseudonormalSpace (Space A S T) :=
  SiteExtension.not_pseudonormal asSiteExtension

end Space

end TopologyByExample.CoreCube
