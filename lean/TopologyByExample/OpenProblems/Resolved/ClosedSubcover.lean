/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram

/-!
# Small closed covers of Polish spaces

Below the covering number of the meagre ideal every closed cover of
a Polish space has a countable subcover. The part that is locally
covered by countably many members is itself countably covered, and any
nonempty remainder would contradict the covering number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ClopenTails

open TopologicalSpace

open CardinalCharacteristics

/-- Every closed cover of a Polish space by fewer than cov(ℳ) members
has a countable subcover. -/
theorem countable_closed_subcover {X I : Type} [TopologicalSpace X] [PolishSpace X]
    (hI : #I < meagreCoveringNumber) (C : I → Set X) (hc : ∀ i, IsClosed (C i))
    (hcov : ∀ x, ∃ i, x ∈ C i) :
    ∃ J : Set I, J.Countable ∧ ∀ x, ∃ i ∈ J, x ∈ C i := by
  let B := {b ∈ countableBasis X | ∃ S : Set I, S.Countable ∧ b ⊆ ⋃ i ∈ S, C i}
  have : Countable B :=
    ((countable_countableBasis X).mono (sep_subset _ _)).to_subtype
  choose S hs hsub using fun b : B ↦ b.property.2
  let J := ⋃ b, S b
  have hj : J.Countable := countable_iUnion hs
  let V := ⋃ b : B, b.val
  have ho : IsOpen V := isOpen_iUnion fun b ↦ isOpen_of_mem_countableBasis b.property.1
  have hv (x) (hx : x ∈ V) : ∃ i ∈ J, x ∈ C i := by
    obtain ⟨b, hb⟩ := mem_iUnion.mp hx
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hsub b hb)
    exact ⟨i, mem_iUnion.mpr ⟨b, hi⟩, h⟩
  let H := Vᶜ
  have hH : IsClosed H := ho.isClosed_compl
  let D (i : I) : Set H := Subtype.val ⁻¹' C i
  have hd (i) (U : Set H) (hu : IsOpen U) (h : U ⊆ D i) : ¬U.Nonempty := by
    rintro ⟨x, hx⟩
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp hu
    have hxw : x.val ∈ W := he.ge hx
    obtain ⟨b, hb, hxb, hbw⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hxw hw
    have hcov' : b ⊆ ⋃ j ∈ insert i J, C j := by
      intro y hy
      by_cases hy' : y ∈ V
      · obtain ⟨j, hj', hm⟩ := hv y hy'
        exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj', hm⟩
      have hmem : (⟨y, hy'⟩ : H) ∈ U := he.le (show y ∈ W from hbw hy)
      exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, h hmem⟩
    have hb' : b ∈ B := ⟨hb, insert i J, hj.insert i, hcov'⟩
    exact x.property (mem_iUnion.mpr ⟨⟨b, hb'⟩, hxb⟩)
  refine ⟨J, hj, fun x ↦ hv x ?_⟩
  by_contra hx
  have : PolishSpace H := hH.polishSpace
  have : Nonempty H := ⟨⟨x, hx⟩⟩
  have hn : ¬ HasIsolatedPoint H := by
    intro hiso
    obtain ⟨y, hy⟩ := hiso.exists_isOpen_singleton
    obtain ⟨i, hi⟩ := hcov y
    exact hd i {y} hy (singleton_subset_iff.mpr hi) (singleton_nonempty _)
  have hm (i) : IsMeagre (D i) := by
    apply IsNowhereDense.isMeagre
    rw [IsNowhereDense, ((hc i).preimage continuous_subtypeVal).closure_eq]
    exact not_nonempty_iff_eq_empty.mp (hd i _ isOpen_interior interior_subset)
  apply sUnion_ne_univ_of_mk_lt_meagreCoveringNumber_polish hn (ℱ := range D)
    (forall_mem_range.mpr hm) (mk_range_le.trans_lt hI)
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨i, hi⟩ := hcov y
  exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩

end TopologyByExample.OpenProblems.Resolved.ClopenTails
