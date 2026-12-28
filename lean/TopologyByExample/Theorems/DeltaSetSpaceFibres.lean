/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpaceRank
import Mathlib.Tactic.TypeStar

/-!
# The Δ property under continuous maps

The property pulls back through finite fibres. A section leaving only
isolated points outside its range also suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample.DeltaSetSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A finite-to-one continuous map into a Δ-space has a Δ-space as domain. -/
theorem of_finite_fibres {f : X → Y} (h : DeltaSetSpace Y) (hc : Continuous f)
    (hf : ∀ y, (f ⁻¹' {y}).Finite) : DeltaSetSpace X := by
  refine iff_majorants.mpr fun u ↦ ?_
  choose v hv using fun y ↦ ((hf y).image u).bddAbove
  obtain ⟨g, hg, ho⟩ := iff_majorants.mp h v
  exact ⟨g ∘ f, fun x ↦ (hv (f x) (mem_image_of_mem u (show x ∈ f ⁻¹' {f x} from rfl))).trans
    (hg (f x)), fun n ↦ (ho n).preimage hc⟩

/-- A retraction with isolated points outside the section preserves and
reflects the Δ property. -/
theorem iff_isolated_retract {b : X → Y} {p : Y → X} (hb : IsEmbedding b)
    (hp : Continuous p) (hl : LeftInverse p b) (hi : ∀ y ∉ range b, IsOpen ({y} : Set Y)) :
    DeltaSetSpace Y ↔ DeltaSetSpace X := by
  refine ⟨of_injective hb.continuous hb.injective, fun h ↦ iff_majorants.mpr fun u ↦ ?_⟩
  obtain ⟨g, hg, hc⟩ := iff_majorants.mp h (u ∘ b)
  refine ⟨fun y ↦ max (g (p y)) (u y), fun _ ↦ le_max_right _ _, fun n ↦ ?_⟩
  apply isOpen_compl_iff.mp
  refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
  by_cases hmem : y ∈ range b
  · obtain ⟨x, rfl⟩ := hmem
    refine ⟨p ⁻¹' {x | g x ≤ n}ᶜ, fun z hz hle ↦ hz ((le_max_left (g (p z)) (u z)).trans hle),
      ((hc n).preimage hp).isOpen_compl, fun he ↦ hy ?_⟩
    exact max_le he ((hg x).trans (hl x ▸ he))
  exact ⟨_, singleton_subset_iff.mpr hy, hi _ hmem, rfl⟩

end TopologyByExample.DeltaSetSpace
