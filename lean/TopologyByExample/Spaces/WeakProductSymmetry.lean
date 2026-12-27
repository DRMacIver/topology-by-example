/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductTranspositions
public import TopologyByExample.Spaces.WeakProductGroupObstruction

/-!
# Which centres give homogeneous weak products?

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

open Cardinal

variable {I G : Type} {L : Set I}

theorem finite_not_homogeneous [One G] [Nontrivial G] [TopologicalSpace G]
    [PreconnectedSpace G] [Nonempty I] (h : L.Finite) : ¬ HomogeneousSpace (Mixed G L) := by
  intro hh
  let z : Mixed G L := ⟨fun _ ↦ star, h.subset (by
    intro i hi
    by_contra hn
    exact hi (inactive (Bool.eq_false_iff.mpr (by simp [hn]))).symm)⟩
  obtain ⟨i⟩ := ‹Nonempty I›
  obtain ⟨e, he⟩ := hh.out (line L i 1) z
  obtain ⟨t, ht⟩ := exists_ne (1 : G)
  apply ht
  apply line_injective (L := L) i
  apply e.injective
  rw [he]
  apply Subtype.ext
  funext j
  have hz := fixed_status (e.continuous.comp (line_continuous i)) t 1 j
  simp only [Function.comp_apply, he] at hz
  exact inactive hz

variable [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
variable [Nontrivial G] [PreconnectedSpace G] [Infinite I]

theorem homogeneous_iff : HomogeneousSpace (Mixed G L) ↔ L.Infinite := by
  refine ⟨fun h hf ↦ finite_not_homogeneous hf h, fun hi ↦ ?_⟩
  have : BihomogeneousSpace (Mixed G L) := bihomogeneous hi
  exact PolishSpaces.bihomogeneous_homogeneous

theorem bihomogeneous_iff : BihomogeneousSpace (Mixed G L) ↔ L.Infinite := by
  exact ⟨fun _ ↦ (homogeneous_iff (G := G)).mp
    PolishSpaces.bihomogeneous_homogeneous, bihomogeneous⟩

theorem group_iff [T1Space G] [FirstCountableTopology G] :
    AdmitsTopologicalGroupStructure (Mixed G L) ↔ #L = #I := by
  refine ⟨fun hg ↦ ?_, full_group⟩
  have hi := (bihomogeneous_iff (G := G) (L := L)).mp
    PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
  exact (mk_set_le L).eq_of_not_lt (fun h ↦ small_not_group hi h hg)

end Switch

end TopologyByExample.WeakProduct
