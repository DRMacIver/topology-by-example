/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.AlmostHereditaryDegree
public import TopologyByExample.Cardinals.ClosedPseudocharacterBounds
import Mathlib.Tactic.TypeStar

/-!
# Almost hereditary Lindelöf degree and points

Around each point cover its complement by open sets with closures
missing the point, or disjoint from closed neighbourhoods of the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a Hausdorff space the selected closures miss the given point. -/
theorem pseudocharacter_le_almostHereditaryLindelof (X : Type u) [TopologicalSpace X]
    [T2Space X] : pseudocharacter X ≤ almostHereditaryLindelof X := by
  refine (pseudocharacter_le_iff (aleph0_le_almostHereditaryLindelof X)).mpr fun x ↦ ?_
  let I := {y : X // y ≠ x}
  choose U V ho hp hy hx hd using fun y : I ↦ t2_separation y.property
  obtain ⟨S, hs, hc⟩ := almostHereditaryLindelof_select U ho
  let W (i : I) := (closure (U i))ᶜ
  refine ⟨W '' S, forall_mem_image.mpr (fun _ _ ↦ isClosed_closure.isOpen_compl),
    Subset.antisymm (fun y h ↦ ?_) ?_, mk_image_le.trans hs⟩
  · by_contra hn
    obtain ⟨i, hi, hc⟩ := mem_iUnion₂.mp (hc (mem_iUnion.mpr ⟨⟨y, hn⟩, hy ⟨y, hn⟩⟩))
    exact mem_sInter.mp h (W i) (mem_image_of_mem _ hi) hc
  refine singleton_subset_iff.mpr (mem_sInter.mpr ?_)
  rintro _ ⟨i, _, rfl⟩
  exact fun h ↦ disjoint_left.mp ((hd i).closure_left (hp i)) h (hx i)

/-- Urysohn separation gives a bound on closed pseudocharacter. -/
theorem closedPseudocharacter_le_almostHereditaryLindelof (X : Type u) [TopologicalSpace X]
    [T25Space X] : closedPseudocharacter X ≤ almostHereditaryLindelof X := by
  refine (closedPseudocharacter_le_iff (aleph0_le_almostHereditaryLindelof X)).mpr fun x ↦ ?_
  let I := {y : X // y ≠ x}
  choose U hy ho V hx hp hd using fun y : I ↦ exists_open_nhds_disjoint_closure y.property
  obtain ⟨S, hs, hc⟩ := almostHereditaryLindelof_select U ho
  refine ⟨V '' S, forall_mem_image.mpr (fun i _ ↦ ⟨hp i, hx i⟩),
    Subset.antisymm (fun y h ↦ ?_) ?_, mk_image_le.trans hs⟩
  · by_contra hn
    obtain ⟨i, hi, hc⟩ := mem_iUnion₂.mp (hc (mem_iUnion.mpr ⟨⟨y, hn⟩, hy ⟨y, hn⟩⟩))
    exact disjoint_left.mp (hd i) hc (mem_iInter₂.mp h _ (mem_image_of_mem _ hi))
  refine singleton_subset_iff.mpr (mem_iInter₂.mpr ?_)
  rintro _ ⟨i, _, rfl⟩
  exact subset_closure (hx i)

end TopologyByExample.Cardinals
