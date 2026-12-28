/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionDiscrete
public import TopologyByExample.Spaces.DeletionSelection
public import TopologyByExample.Spaces.MoreDeletionStrategic
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.RetractGames

/-!
# Simulating cover games through the countable-deletion space

The full countable-deletion refinement maps bijectively and
continuously onto the countably bounded nowhere dense refinement.
If compact sets in the latter are finite, this map even transfers
winning strategies for compact covers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement CoverGames

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

/-- The identity on points, from the finer countable-deletion topology. -/
noncomputable def compareCountable (x : CountableDeletion X) : Space X ℵ₀ :=
  toBase.symm (CountableDeletion.out x)

theorem continuous_compare : Continuous (compareCountable (X := X)) := by
  refine continuous_def.mpr fun W hw ↦ CountableDeletion.isOpenIff.mpr fun x hx ↦ ?_
  obtain ⟨V, hv, hxv, E, he, hs⟩ := isOpen_iff.mp hw (compareCountable x) hx
  exact ⟨V, hv, hxv, E, le_aleph0_iff_set_countable.mp
    ((mem_ideal.mp he).2.trans (max_le le_rfl le_rfl)),
    fun y hy hn ↦ hs (a := CountableDeletion.out y) ⟨hy, hn⟩⟩

theorem point_original {r : Size} {m : Memory} (h : Wins .point r m (Space X κ)) :
    Wins .point r m X := by
  let i : X → Space X κ := toBase.symm
  refine h.simulate (image i) ?_ (retract_sim continuous_toBase (fun _ ↦ rfl))
  rintro _ ⟨x, rfl⟩
  exact ⟨i x, image_singleton⟩

theorem selection_iff {r : Size} :
    Wins .point r .sequence (Space X ℵ₀) ↔ Wins .point r .sequence X := by
  refine ⟨point_original, fun h ↦ ?_⟩
  let i (x : Space X ℵ₀) := CountableDeletion.mk (toBase x)
  refine (CountableDeletion.point_refined h).simulate (image i) ?_
    (retract_sim continuous_compare (fun _ ↦ rfl))
  rintro _ ⟨x, rfl⟩
  exact ⟨i x, image_singleton⟩

theorem strategic [SigmaCompactSpace X] [T2Space X] [PerfectSpace X] :
    Wins .compact .fin .history (Space X ℵ₀) := by
  let i (x : Space X ℵ₀) := CountableDeletion.mk (toBase x)
  refine CountableDeletion.strategic_k_menger.simulate (image i) ?_
    (retract_sim continuous_compare (fun _ ↦ rfl))
  intro K hk
  exact ((anticompact.finite_of_isCompact K hk).image i).isCompact

end TopologyByExample.ThinDeletion
