/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.LocallyFinite

/-!
# Star-Lindelöf spaces: Lindelöf spaces and discrete families of clopen sets

Two elementary facts about star-Lindelöf spaces (every open cover `𝒰` has a countable set `C`
whose star `St(C, 𝒰)` is the whole space):

* `starLindelofSpace_of_lindelofSpace`: a Lindelöf space is star-Lindelöf (pick a point in each
  member of a countable subcover);
* `not_starLindelofSpace_of_locallyFinite`: a space with an uncountable locally finite family of
  pairwise disjoint nonempty clopen sets is not star-Lindelöf (cover by the family and the
  complement of its union, which is closed by local finiteness; a countable set meets only
  countably many members of the family, so its star misses a member).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologyByExample.OpenProblems

namespace TopologyByExample.StarLindelof

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- A Lindelöf space is star-Lindelöf. -/
theorem starLindelofSpace_of_lindelofSpace [LindelofSpace X] : StarLindelofSpace X := by
  intro 𝒰 hopen hcover
  obtain ⟨𝒱, h𝒱c, h𝒱cov⟩ :=
    isLindelof_univ.elim_countable_subcover (fun U : 𝒰 => (U : Set X))
      (fun U => hopen U U.property) (by rw [← hcover, sUnion_eq_iUnion])
  classical
  let pick : 𝒰 → Set X := fun U => if h : (U : Set X).Nonempty then {h.some} else ∅
  refine ⟨⋃ U ∈ 𝒱, pick U, h𝒱c.biUnion fun U _ => ?_, eq_univ_of_forall fun x => ?_⟩
  · by_cases h : (U : Set X).Nonempty
    · simp only [pick, h, ↓reduceDIte]; exact countable_singleton _
    · simp only [pick, h, ↓reduceDIte]; exact countable_empty
  obtain ⟨U, hU𝒱, hxU⟩ := mem_iUnion₂.1 (h𝒱cov (mem_univ x))
  have hne : (U : Set X).Nonempty := ⟨x, hxU⟩
  refine mem_sUnion.2 ⟨U, ⟨U.property, hne.some, mem_iUnion₂.2 ⟨U, hU𝒱, ?_⟩, hne.some_mem⟩, hxU⟩
  simp only [pick, hne, ↓reduceDIte, mem_singleton_iff]

/-- A space with an uncountable locally finite family of pairwise disjoint nonempty clopen sets is
not star-Lindelöf. -/
theorem not_starLindelofSpace_of_locallyFinite {ι : Type v} [Uncountable ι] {U : ι → Set X}
    (hU : ∀ i, IsClopen (U i)) (hne : ∀ i, (U i).Nonempty) (hdisj : Pairwise (Disjoint on U))
    (hlf : LocallyFinite U) : ¬ StarLindelofSpace X := by
  intro h
  have hclosed : IsClosed (⋃ i, U i) := hlf.isClosed_iUnion fun i => (hU i).1
  obtain ⟨C, hCc, hC⟩ := h (range U ∪ {(⋃ i, U i)ᶜ})
    (by
      rintro V (⟨i, rfl⟩ | hV)
      · exact (hU i).2
      · rw [mem_singleton_iff.1 hV]; exact hclosed.isOpen_compl)
    (eq_univ_of_forall fun x => by
      by_cases hx : x ∈ ⋃ i, U i
      · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
        exact mem_sUnion.2 ⟨U i, Or.inl ⟨i, rfl⟩, hi⟩
      · exact mem_sUnion.2 ⟨_, Or.inr rfl, hx⟩)
  -- only countably many members of the family meet `C`
  have hJ : {i | (C ∩ U i).Nonempty}.Countable := by
    have hsub : {i | (C ∩ U i).Nonempty} ⊆ ⋃ c ∈ C, {i | c ∈ U i} := by
      rintro i ⟨c, hcC, hci⟩
      exact mem_iUnion₂.2 ⟨c, hcC, hci⟩
    refine (hCc.biUnion fun c _ => ?_).mono hsub
    refine Subsingleton.countable fun i hi j hj => ?_
    by_contra hij
    exact disjoint_left.1 (hdisj hij) hi hj
  obtain ⟨i, hi⟩ : ∃ i, i ∉ {i | (C ∩ U i).Nonempty} := by
    by_contra hall
    push Not at hall
    exact not_countable_univ (hJ.mono fun i _ => hall i)
  obtain ⟨y, hy⟩ := hne i
  obtain ⟨V, ⟨hV, hVC⟩, hyV⟩ := mem_sUnion.1 (hC ▸ mem_univ y)
  rcases hV with ⟨j, rfl⟩ | hV
  · have hij : i = j := by
      by_contra hij
      exact disjoint_left.1 (hdisj hij) hy hyV
    subst hij
    exact hi hVC
  · rw [mem_singleton_iff.1 hV] at hyV
    exact hyV (mem_iUnion.2 ⟨i, hy⟩)

end TopologyByExample.StarLindelof
