/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnGapStructure
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Operators.Sum

/-!
# Separating the column limits

In regular countably paracompact spaces closed Lindelöf sets can be
separated from disjoint closed sets, giving pseudonormality. Here even
separating the column limits from the ordinal sides would force a
decomposition into a countable clopen part and a closed subspace of the
old countably paracompact space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Regularity and countable paracompactness separate a closed Lindelöf
subset from any disjoint closed set. -/
theorem separatedNhds_of_closed_lindelof {X : Type*} [TopologicalSpace X]
    [RegularSpace X] [CountablyParacompactSpace X]
    {A B : Set X} (ha : IsClosed A) (hl : IsLindelof A) (hb : IsClosed B)
    (hd : Disjoint A B) : SeparatedNhds A B := by
  let U := {W : Set X | IsOpen W ∧ closure W ⊆ Bᶜ}
  have hcov : A ⊆ ⋃ W ∈ U, W := by
    intro x hx
    have h : Bᶜ ∈ 𝓝 x := hb.isOpen_compl.mem_nhds (disjoint_left.mp hd hx)
    obtain ⟨W, ⟨hxw, hw⟩, hW⟩ := (hasBasis_opens_closure x).mem_iff.mp h
    exact mem_iUnion₂.mpr ⟨W, ⟨hw, hW⟩, hxw⟩
  obtain ⟨T, htu, htc, ht⟩ := hl.elim_countable_subcover_image
    (b := U) (c := id) (fun _ hw ↦ hw.1) hcov
  have hc : ⋃₀ insert Aᶜ T = univ := by
    rw [sUnion_insert]
    refine eq_univ_of_forall fun x ↦ or_iff_not_imp_left.mpr fun h ↦ ?_
    obtain ⟨W, hw, hx⟩ := mem_iUnion₂.mp (ht (not_not.mp h))
    exact mem_sUnion_of_mem hx hw
  have ho : ∀ W ∈ insert Aᶜ T, IsOpen W := by
    rintro W (rfl | hw)
    · exact ha.isOpen_compl
    exact (htu hw).1
  obtain ⟨V, hv, hcV, hf, hr⟩ :=
    CountablyParacompactSpace.locallyFinite_refinement _ (htc.insert _) ho hc
  let I := {W : V | closure W.val ⊆ Bᶜ}
  let R (i : I) := i.val.val
  have hfin : LocallyFinite R := hf.comp_injective Subtype.val_injective
  have hclosed : IsClosed (⋃ i, closure (R i)) := hfin.closure.isClosed_iUnion fun _ ↦
    isClosed_closure
  refine ⟨⋃ i, R i, (⋃ i, closure (R i))ᶜ, isOpen_iUnion (fun i ↦ hv _ i.val.property),
    hclosed.isOpen_compl, ?_, ?_, disjoint_compl_right.mono_left (iUnion_mono fun _ ↦
      subset_closure)⟩
  · intro x hx
    obtain ⟨W, hw, hxw⟩ := mem_sUnion.mp (hcV.symm ▸ mem_univ x : x ∈ ⋃₀ V)
    obtain ⟨P, hp, hwp⟩ := hr W hw
    rcases hp with rfl | hp
    · exact (hwp hxw hx).elim
    exact mem_iUnion.mpr ⟨⟨⟨W, hw⟩, (closure_mono hwp).trans (htu hp).2⟩, hxw⟩
  intro x hx h
  obtain ⟨i, hi⟩ := mem_iUnion.mp h
  exact i.property hi hx

/-- In particular every regular countably paracompact space is pseudonormal. -/
theorem PseudonormalSpace.of_regular_countablyParacompact {X : Type*} [TopologicalSpace X]
    [RegularSpace X] [CountablyParacompactSpace X] : PseudonormalSpace X :=
  ⟨fun {_ _} hc ha hb hd ↦ separatedNhds_of_closed_lindelof ha hc.isLindelof hb hd⟩

namespace ColumnGap

/-- The points at or above a column-dependent cutoff. -/
def upper (g : ℕ → ℕ) : Set ℕ := {k | g (Nat.unpair k).1 ≤ (Nat.unpair k).2}

/-- Membership in the trace of a cutoff. -/
theorem pair_mem_upper {g : ℕ → ℕ} {n m : ℕ} : Nat.pair n m ∈ upper g ↔ g n ≤ m := by
  simp only [upper, mem_ofPred_eq, Nat.unpair_pair]

namespace Data

variable (C : Data)

/-- One cutoff removes all but finitely many points from each increment. -/
def Bounded : Prop :=
  ∃ g : ℕ → ℕ, ∀ s a, ((C.gap.layer s a \ C.gap.layer s ⊥) ∩ upper g).Finite

/-- Pseudonormality separates the tips from both ordinal sides. -/
theorem bounded_of_pseudonormalSpace (h : PseudonormalSpace C.Space) : C.Bounded := by
  have hd : Disjoint (range C.tip)
      (range (C.old ∘ C.gap.edge false) ∪ range (C.old ∘ C.gap.edge true)) := by
    rw [disjoint_left]
    rintro _ ⟨n, rfl⟩ (⟨a, he⟩ | ⟨a, he⟩) <;> cases he
  obtain ⟨U, V, hu, hv, ht, he, hdis⟩ := PseudonormalSpace.out
    (countable_range C.tip) C.isClosed_tips
    ((C.isClosedEmbedding_edge false).isClosed_range.union
      (C.isClosedEmbedding_edge true).isClosed_range) hd
  choose g hg using fun n ↦ eventually_atTop.mp (hu.2 n (ht (mem_range_self n)))
  have hside (s : Bool) (a : OmegaOne) : C.old (C.gap.edge s a) ∈ V := by
    cases s
    · exact he (.inl ⟨_, rfl⟩)
    exact he (.inr ⟨_, rfl⟩)
  refine ⟨g, fun s a ↦ ?_⟩
  apply (C.gap.finite_missing hv.1 (s := s) (i := ⊥) (fun i _ ↦ hside s i) a).subset
  rintro k ⟨hk, hkg⟩
  refine ⟨hk, disjoint_left.mp hdis ?_⟩
  simpa only [col, pt, Nat.pair_unpair] using hg _ _ hkg

/-- With a common cutoff the upper part together with the tips is countable and clopen. -/
theorem exists_countable_clopen (h : C.Bounded) :
    ∃ S : Set C.Space, IsClopen S ∧ S.Countable ∧ range C.tip ⊆ S := by
  obtain ⟨g, hg⟩ := h
  let S := range C.tip ∪ C.pt '' upper g
  have ho : IsOpen S := by
    constructor
    · rintro s a _ (⟨n, e⟩ | ⟨k, _, e⟩) <;> cases e
    exact fun n _ ↦ (eventually_ge_atTop (g n)).mono fun m hm ↦
      .inr ⟨_, pair_mem_upper.mpr hm, rfl⟩
  refine ⟨S, ⟨isOpen_compl_iff.mp ?_, ho⟩,
    (countable_range _).union ((to_countable _).image _), subset_union_left⟩
  constructor
  · intro s a ha _
    refine ⟨⊥, ha, (hg s a).toFinset, ?_⟩
    rintro x hx (⟨n, he⟩ | ⟨k, hk, he⟩)
    · cases he
    cases Space.base.inj he
    obtain ⟨h₁, h₂, hf⟩ := C.gap.pt_mem_block.mp hx
    exact hf ((hg s a).mem_toFinset.mpr ⟨⟨h₁, h₂⟩, hk⟩)
  exact fun n hn ↦ (hn (.inl (mem_range_self n))).elim

/-- The countable clopen part is paracompact, and its complement is closed
in the old countably paracompact space. -/
theorem countablyParacompactSpace_of_bounded (h : C.Bounded) :
    CountablyParacompactSpace C.Space := by
  classical
  obtain ⟨S, hs, hc, ht⟩ := C.exists_countable_clopen h
  have hsub : Sᶜ ⊆ range C.old := by
    rintro (p | n) hx
    · exact mem_range_self p
    exact (hx (ht (mem_range_self n))).elim
  have hpre : IsClosed (C.old ⁻¹' Sᶜ) := hs.compl.isClosed.preimage C.isOpenEmbedding_old.continuous
  let e := C.isOpenEmbedding_old.isEmbedding.homeomorphOfSubsetRange hsub
  have : CountablyParacompactSpace ↥(Sᶜ) :=
    (Homeomorph.countablyParacompactSpace_iff e).mp
      hpre.isClosedEmbedding_subtypeVal.countablyParacompactSpace
  have := hc.to_subtype
  let split : S ⊕ ↥(Sᶜ) ≃ₜ C.Space := (Equiv.Set.sumCompl S).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hs.isOpen.isOpenMap_subtypeVal, hs.compl.isOpen.isOpenMap_subtypeVal⟩)
  exact (Homeomorph.countablyParacompactSpace_iff split).mp inferInstance

/-- Pseudonormality is equivalent to the common cutoff condition. -/
theorem pseudonormalSpace_iff : PseudonormalSpace C.Space ↔ C.Bounded := by
  refine ⟨C.bounded_of_pseudonormalSpace, fun h ↦ ?_⟩
  have := C.countablyParacompactSpace_of_bounded h
  exact PseudonormalSpace.of_regular_countablyParacompact

/-- Countable paracompactness is equivalent to the same common cutoff condition. -/
theorem countablyParacompactSpace_iff : CountablyParacompactSpace C.Space ↔ C.Bounded :=
  ⟨fun _ ↦ C.bounded_of_pseudonormalSpace PseudonormalSpace.of_regular_countablyParacompact,
    C.countablyParacompactSpace_of_bounded⟩

/-- A common cutoff rules out coverage, since its graph meets each column and each increment in a
finite set. -/
theorem not_covers_of_bounded (h : C.Bounded) : ¬ C.Covers := by
  obtain ⟨g, hg⟩ := h
  let f (n : ℕ) := Nat.pair n (g n)
  have hi : Function.Injective f := fun _ _ e ↦ (Nat.pair_eq_pair.mp e).1
  intro hc
  rcases hc _ (infinite_range_of_injective hi) with ⟨n, hn⟩ | ⟨s, a, ha⟩
  · apply hn
    apply (finite_singleton (g n)).subset
    rintro m ⟨i, he⟩
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
    rfl
  apply ha
  apply (hg s a).subset
  rintro _ ⟨⟨n, rfl⟩, h⟩
  exact ⟨h, pair_mem_upper.mpr le_rfl⟩

end Data
end ColumnGap
end TopologyByExample
