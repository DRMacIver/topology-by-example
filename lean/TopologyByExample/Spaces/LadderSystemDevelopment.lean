/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemTopology
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.SeparationMore

/-!
# Developing a ladder space by grading the nodes

A natural-number grading tending to infinity along each ladder
is equivalent both to developability and to the set of tips
being a countable intersection of open sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Data

open Set Topology TopologicalSpace Space

variable {I N : Type} (A : Data I N)

/-- The grades of the nodes tend to infinity along every ladder. -/
def Graded : Prop := ∃ r : N → ℕ, ∀ i k, ∃ m, ∀ n ≥ m, k ≤ r (A.s i n)

variable {A}

theorem Graded.developable (h : A.Graded) : Develop.Developable A.Space := by
  obtain ⟨r, hr⟩ := h
  choose m hm using hr
  let U (k : ℕ) : A.Space → Set A.Space
    | tip i => A.basic i (max k (m i k))
    | node u => {node u}
  refine ⟨U, ?_, ?_⟩
  · rintro k (i | u)
    · exact ⟨A.isOpen_basic _ _, rfl⟩
    exact ⟨A.isOpen_node _, rfl⟩
  rintro (i | u) W hw
  · obtain ⟨k, _, hk⟩ := (A.cell_basis _).mem_iff.mp hw
    refine ⟨k, ?_⟩
    rintro (j | v) hp
    · obtain rfl := tip_mem_basic.mp hp
      exact (basic_mono (le_max_left _ _)).trans hk
    cases mem_singleton_iff.mp hp
  refine ⟨r u + 1, ?_⟩
  rintro (j | v) hp
  · obtain ⟨n, hn, he⟩ := node_mem_basic.mp hp
    have ht := hm j (r u + 1) n ((le_max_right _ _).trans hn)
    rw [he] at ht
    exact (Nat.not_succ_le_self _ ht).elim
  exact singleton_subset_iff.mpr ((mem_singleton_iff.mp hp) ▸ mem_of_mem_nhds hw)

theorem Graded.moore (h : A.Graded) : Develop.Moore A.Space :=
  ⟨⟨inferInstance, inferInstance⟩, h.developable⟩

theorem tips_gdelta_of_developable (h : Develop.Developable A.Space) : IsGδ A.tips := by
  obtain ⟨U, ho, hu⟩ := h.out
  let V (k : ℕ) := ⋃ i, U k (tip i)
  refine isGδ_iff_eq_iInter_nat.mpr ⟨V,
    fun k ↦ isOpen_iUnion fun _ ↦ (ho k _).1, ?_⟩
  refine Subset.antisymm ?_ ?_
  · rintro _ ⟨i, rfl⟩
    exact mem_iInter.mpr fun k ↦ mem_iUnion.mpr ⟨i, (ho k _).2⟩
  rintro (i | u) h
  · exact A.tip_mem_tips i
  obtain ⟨k, hk⟩ := hu _ _ ((A.isOpen_node u).mem_nhds rfl)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (mem_iInter.mp h k)
  cases mem_singleton_iff.mp (hk _ hi (ho k _).2)

theorem graded_of_tips_gdelta (h : IsGδ A.tips) : A.Graded := by
  obtain ⟨U, ho, he⟩ := h.eq_iInter_nat
  have miss (u : N) : ∃ k, node u ∉ U k := by
    by_contra! hh
    exact A.node_notMem_tips u (he.ge (mem_iInter.mpr hh))
  choose r hr using miss
  refine ⟨r, fun i k ↦ ?_⟩
  choose t ht using fun l ↦ basic_of_open (ho l)
    (mem_iInter.mp (he.le (A.tip_mem_tips i)) l)
  obtain ⟨m, hm⟩ := ((finite_lt_nat k).image t).bddAbove
  refine ⟨m, fun n hn ↦ le_of_not_gt fun hlt ↦ ?_⟩
  exact hr _ (ht _ (node_mem_basic.mpr ⟨n, (hm (mem_image_of_mem t hlt)).trans hn, rfl⟩))

theorem Graded.all_gdelta (h : A.Graded) (S : Set A.Space) : IsGδ S := by
  have ht := tips_gdelta_of_developable h.developable
  have hc : IsClosed (A.tips \ S) :=
    isClosed_of_subset_discrete_closed sdiff_subset A.isDiscrete_tips A.isClosed_tips
  have ho : IsOpen (S \ A.tips) := isOpen_iff.mpr fun i hi ↦ (hi.2 (A.tip_mem_tips i)).elim
  have he : S = (A.tips \ S)ᶜ ∩ (A.tips ∪ (S \ A.tips)) := by tauto_set
  rw [he]
  exact hc.isOpen_compl.isGδ.inter (ht.union ho.isGδ)

theorem Graded.gdelta (h : A.Graded) : GDeltaSpace A.Space :=
  ⟨fun {_} _ ↦ h.all_gdelta _⟩

variable (A)

theorem developable_iff : Develop.Developable A.Space ↔ A.Graded :=
  ⟨fun h ↦ graded_of_tips_gdelta (tips_gdelta_of_developable h), Graded.developable⟩

theorem tips_gdelta_iff : IsGδ A.tips ↔ A.Graded :=
  ⟨graded_of_tips_gdelta, fun h ↦ h.all_gdelta _⟩

theorem gdelta_iff : GDeltaSpace A.Space ↔ A.Graded :=
  ⟨fun h ↦ graded_of_tips_gdelta (h.out A.isClosed_tips), Graded.gdelta⟩

end TopologyByExample.LadderSystems.Data
