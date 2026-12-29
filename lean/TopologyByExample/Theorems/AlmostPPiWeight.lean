/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.VolterraSpaces
import Mathlib.Tactic.TypeStar

/-!
# π-bases in hereditarily separable almost P-spaces

For each point the intersection of all its neighbourhoods has nonempty
interior. The interiors obtained from a countable dense set form a π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AlmostPSpace

variable {X : Type*} [TopologicalSpace X] [HereditarilySeparableSpace X]

/-- The intersection of all neighbourhoods of a point has nonempty interior. -/
theorem interior_specializes_nonempty (h : AlmostPSpace X) (x : X) :
    (interior {y : X | y ⤳ x}).Nonempty := by
  let S := {y : X | ¬ y ⤳ x}
  have := HereditarilySeparableSpace.out S
  obtain ⟨D, hc, hs, hd⟩ := exists_countable_dense_subset S
  have := hc.to_subtype
  choose U hu hxu hdu using fun d : D ↦ not_specializes_iff_exists_open.mp (hs d.property)
  have hg : IsGδ (⋂ d, U d) := IsGδ.iInter fun d ↦ (hu d).isGδ
  obtain ⟨w, hw⟩ := h _ hg ⟨x, mem_iInter.mpr hxu⟩
  refine ⟨w, interior_maximal ?_ isOpen_interior hw⟩
  intro y hy
  by_contra hn
  obtain ⟨d, hdw, hdd⟩ := mem_closure_iff.mp (hd hn) _ isOpen_interior hy
  exact hdu ⟨d, hdd⟩ (mem_iInter.mp (interior_subset hdw) ⟨d, hdd⟩)

/-- Hereditarily separable almost P-spaces have countable π-weight. -/
theorem countablePiWeight (h : AlmostPSpace X) : CountablePiWeight X := by
  have := HereditarilySeparableSpace.out (univ : Set X)
  obtain ⟨D, hc, -, hd⟩ := exists_countable_dense_subset (univ : Set X)
  have hD : Dense D := fun x ↦ hd (mem_univ x)
  let V (x : X) := interior {y : X | y ⤳ x}
  refine ⟨_, ⟨?_, ?_⟩, hc.image V⟩
  · rintro _ ⟨x, -, rfl⟩
    exact ⟨isOpen_interior, h.interior_specializes_nonempty x⟩
  intro U hu hn
  obtain ⟨x, hx, hxd⟩ := hD.inter_open_nonempty U hu hn
  refine ⟨_, mem_image_of_mem V hxd, fun y hy ↦ ?_⟩
  exact (show y ⤳ x from interior_subset hy).mem_open hu hx

end TopologyByExample.AlmostPSpace
