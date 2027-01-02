/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.Basis
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Directed suprema in the space of finite tests

A directed set of stages has a supremum precisely when the union of its
supports is finite or is the full set of tests. The points failing just one
test prevent any other infinite union from having a supremum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Alpha.ScottModel

open Point

variable {X J : Type*} {V : J → Set X} {D : Set (Point V)} {s : Point V}

/-- Stages using only tests drawn from `S`. -/
def stages (V : J → Set X) (S : Set J) : Set (Point V) :=
  {q | ∃ F : Finset J, (F : Set J) ⊆ S ∧ q = stage F}

/-- Every restriction of the stages contains the empty stage. -/
theorem stages_nonempty (V : J → Set X) (S : Set J) : (stages V S).Nonempty :=
  ⟨stage ∅, ∅, fun _ h ↦ (Finset.notMem_empty _ h).elim, rfl⟩

/-- The stages using tests from any prescribed set are directed. -/
theorem stages_directed (V : J → Set X) (S : Set J) :
    DirectedOn SpecLE (stages V S) := by
  classical
  rintro _ ⟨F, hf, rfl⟩ _ ⟨G, hg, rfl⟩
  refine ⟨stage (F ∪ G), ⟨F ∪ G, ?_, rfl⟩, stage_le.mpr ?_, stage_le.mpr ?_⟩
  · rw [Finset.coe_union]
    exact union_subset hf hg
  · exact fun _ hj ↦ Finset.mem_union_left _ hj
  · exact fun _ hj ↦ Finset.mem_union_right _ hj

/-- The apex is the least upper bound of all stages. -/
theorem stages_lub (V : J → Set X) :
    IsSpecLUB (stages V univ) (apex : Point V) := by
  constructor
  · rintro _ ⟨F, -, rfl⟩
    exact stage_le.mpr (apex_mem V F)
  exact fun q hq ↦ apex_le fun F ↦ hq _ ⟨F, subset_univ _, rfl⟩

/-- The lower set of the apex consists of the apex and the stages. -/
theorem below_apex (h : SpecLE s apex) : s = apex ∨ ∃ F, s = stage F := by
  cases s with
  | stage F => exact Or.inr ⟨F, rfl⟩
  | apex => exact Or.inl rfl
  | leaf y => cases eq_of_isOpen (isOpen_leaf V y) h
  | miss j => cases eq_of_isOpen (isOpen_miss V j) h

/-- A test passed at a supremum below the apex was passed by a member of the set. -/
theorem test_of_lub (h : IsSpecLUB D s) (hs : SpecLE s apex) {j : J}
    (hj : j ∈ support s) : ∃ q ∈ D, j ∈ support q := by
  by_contra! hn
  have hb : SpecLE s (miss j) := by
    apply h.2
    intro q hq
    rcases below_apex ((h.1 q hq).trans hs) with rfl | ⟨F, rfl⟩
    · exact (hn _ hq (mem_univ j)).elim
    exact stage_le.mpr fun _ hi he ↦ hn _ hq ((mem_singleton_iff.mp he) ▸ hi)
  exact (support_mono hb hj) rfl

/-- Directedness combines all the tests in one finite list. -/
theorem cone_of_lub (hne : D.Nonempty) (hd : DirectedOn SpecLE D)
    (h : IsSpecLUB D s) (hs : SpecLE s apex) {F : Finset J}
    (hf : s ∈ cone V F) : ∃ q ∈ D, q ∈ cone V F := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    obtain ⟨q, hq⟩ := hne
    exact ⟨q, hq, fun _ hj ↦ (Finset.notMem_empty _ hj).elim⟩
  | @insert j F _ ih =>
    obtain ⟨p, hp, hj⟩ := test_of_lub h hs (hf (Finset.mem_insert_self j F))
    obtain ⟨q, hq, hg⟩ := ih (fun _ ht ↦ hf (Finset.mem_insert_of_mem ht))
    obtain ⟨r, hr, hp', hq'⟩ := hd _ hp _ hq
    refine ⟨r, hr, fun i hi ↦ ?_⟩
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact support_mono hp' hj
    exact support_mono hq' (hg hi)

/-- Every open set meets any directed set with supremum in that open set. -/
theorem isScottOpen {U : Set (Point V)} (ho : IsOpen U) : IsScottOpenSpec U := by
  refine ⟨IsOpen.isSaturated ho, fun E hne hd t h ht ↦ ?_⟩
  by_cases he : t ∈ E
  · exact ⟨t, he, ht⟩
  have ha : SpecLE t apex := by
    apply h.2
    intro q hq
    cases q with
    | stage F => exact stage_le.mpr (apex_mem V F)
    | apex => exact specLE_refl _
    | leaf y =>
      exact (he ((eq_of_isOpen (isOpen_leaf V y) (h.1 _ hq)).symm ▸ hq)).elim
    | miss j =>
      exact (he ((eq_of_isOpen (isOpen_miss V j) (h.1 _ hq)).symm ▸ hq)).elim
  obtain ⟨F, hf, hu⟩ : ∃ F, t ∈ cone V F ∧ cone V F ⊆ U := by
    rcases below_apex ha with rfl | ⟨F, rfl⟩
    · obtain ⟨F, hf⟩ := ho.2 ht
      exact ⟨F, apex_mem V F, hf⟩
    exact ⟨F, stage_mem V F, ho.1 F ht⟩
  obtain ⟨q, hq, hq'⟩ := cone_of_lub hne hd h ha hf
  exact ⟨q, hq, hu hq'⟩

/-- The topology of finite tests is the Scott topology of its specialisation order. -/
instance : ScottTopologySpace (Point V) where
  isOpen_iff_isScottOpenSpec U := by
    refine ⟨isScottOpen, fun h ↦ ?_⟩
    have sub (F) (hf : stage F ∈ U) : cone V F ⊆ U :=
      fun q hq ↦ isSaturated_iff_forall_specLE.mp h.1 _ hf q (stage_le.mpr hq)
    refine ⟨sub, fun hp ↦ ?_⟩
    obtain ⟨_, ⟨F, -, rfl⟩, hf⟩ :=
      h.2 _ (stages_nonempty V univ) (stages_directed V univ) _ (stages_lub V) hp
    exact ⟨F, sub F hf⟩

/-- For every pool of tests the corresponding stages have a supremum precisely
when the pool is finite or contains every test. -/
theorem stages_lub_iff (V : J → Set X) (S : Set J) :
    (∃ s, IsSpecLUB (stages V S) s) ↔ S.Finite ∨ S = univ := by
  constructor
  · rintro ⟨s, h⟩
    have ha : SpecLE s apex := h.2 _ (by
      rintro _ ⟨F, -, rfl⟩
      exact stage_le.mpr (apex_mem V F))
    have he : S = support s := by
      refine Subset.antisymm (fun j hj ↦ ?_) fun j hj ↦ ?_
      · apply support_mono (h.1 _ ⟨{j}, ?_, rfl⟩)
        · exact Finset.mem_singleton_self _
        rw [Finset.coe_singleton]
        exact singleton_subset_iff.mpr hj
      obtain ⟨_, ⟨F, hf, rfl⟩, hF⟩ := test_of_lub h ha hj
      exact hf hF
    rw [he]
    rcases below_apex ha with rfl | ⟨F, rfl⟩
    · exact Or.inr rfl
    exact Or.inl F.finite_toSet
  rintro (hf | rfl)
  · refine ⟨stage hf.toFinset, ?_, fun q hq ↦ hq _ ⟨hf.toFinset, hf.coe_toFinset.le, rfl⟩⟩
    rintro _ ⟨F, hh, rfl⟩
    exact stage_le.mpr (hh.trans hf.coe_toFinset.ge)
  exact ⟨apex, stages_lub V⟩

/-- With infinitely many tests some nonempty directed set has no supremum. -/
theorem not_dSpace [Infinite J] (V : J → Set X) : ¬DSpace (Point V) := by
  intro h
  obtain ⟨j⟩ := (inferInstance : Nonempty J)
  let S : Set J := univ \ {j}
  obtain ⟨s, hs, -⟩ := h.exists_lub_and_mem_closure _ (stages_nonempty V S) (stages_directed V S)
  rcases (stages_lub_iff V S).mp ⟨s, hs⟩ with hf | he
  · exact (infinite_univ.sdiff (finite_singleton j)) hf
  exact (show j ∉ S from fun hj ↦ hj.2 rfl) (he.symm ▸ mem_univ j)

/-- Directed incompleteness rules out well-filteredness. -/
theorem not_wellFiltered [Infinite J] (V : J → Set X) : ¬WellFilteredSpace (Point V) :=
  fun _ ↦ not_dSpace V dSpace_of_wellFilteredSpace

/-- In particular the model is not sober. -/
theorem not_sober [Infinite J] (V : J → Set X) : ¬SoberSpace (Point V) :=
  fun _ ↦ not_wellFiltered V wellFilteredSpace_of_soberSpace

end TopologyByExample.Alpha.ScottModel
