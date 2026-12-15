/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardNovak
public import TopologyByExample.Cardinals.StandardStoneCompact
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Pseudocharacter and Lindelöf degree of Novák's space

A closed set meeting Novák's space in at most one point is finite. This
allows us to lift isolating families to the compactification, and to
isolate omitted points by covers of the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open NovakSpace NovakInvolution

private abbrev K := Ultrafilter ℕ

private theorem shrink {U : Set K} {x : K} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set K, IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
  obtain ⟨_, ⟨A, rfl⟩, hA, hs⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hx ho
  exact ⟨_, ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩, hA, hs⟩

private theorem isolate {k : Cardinal.{0}} (hk : ℵ₀ ≤ k) (x : K) {I : Type}
    (hi : #I ≤ k) (V : I → Set K) (ho : ∀ i, IsClopen (V i)) (hx : ∀ i, x ∈ V i)
    (hs : ∀ y ∈ underlying, (∀ i, y ∈ V i) → y = x) :
    ∃ B : Set (Set K), (∀ b ∈ B, IsClopen b) ∧ ⋂₀ B = {x} ∧ #B ≤ k := by
  let F := ⋂ i, V i
  have hf : F.Finite := by
    by_contra h
    obtain ⟨y, hy, hyF, hn⟩ := novak_meets (isClosed_iInter fun i ↦ (ho i).1) h x
    exact hn (hs y hy (mem_iInter.mp hyF))
  obtain ⟨W, hw, hW, ht⟩ := shrink
    (hf.sdiff (t := {x})).isClosed.isOpen_compl (show x ∈ (F \ {x})ᶜ from fun h ↦ h.2 rfl)
  refine ⟨insert W (range V), ?_, ?_, mk_insert_le.trans
    ((add_le_add (mk_range_le.trans hi) (one_lt_aleph0.le.trans hk)).trans_eq (add_eq_self hk))⟩
  · rintro _ (rfl | ⟨i, rfl⟩)
    · exact hw
    · exact ho i
  rw [sInter_insert, sInter_range]
  exact Subset.antisymm (fun _ h ↦ by_contra fun hn ↦ ht h.1 ⟨h.2, hn⟩)
    (singleton_subset_iff.mpr ⟨hW, mem_iInter.mpr hx⟩)

private theorem novak_character_le : character Carrier ≤ pseudocharacter Carrier := by
  have hk := aleph0_le_pseudocharacter Carrier
  rw [character_le_iff hk]
  intro x
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff (X := Carrier) hk).mp le_rfl x
  have hm : x ∈ ⋂₀ B := he.symm ▸ mem_singleton x
  have h (b : B) : ∃ V : Set K, IsClopen V ∧ x.val ∈ V ∧ Subtype.val ⁻¹' V ⊆ b.val := by
    obtain ⟨W, hw, heq⟩ := isOpen_induced_iff.mp (ho _ b.property)
    have hx : x.val ∈ W := (show x ∈ Subtype.val ⁻¹' W by
      rw [heq]
      exact mem_sInter.mp hm _ b.property)
    obtain ⟨V, hv, hxV, hs⟩ := shrink hw hx
    exact ⟨V, hv, hxV, (preimage_mono hs).trans heq.subset⟩
  choose V hv hxv hs using h
  have heq : ∀ y ∈ underlying, (∀ i, y ∈ V i) → y = x.val := by
    intro y hy hyV
    have hym : (⟨y, hy⟩ : Carrier) ∈ ⋂₀ B :=
      mem_sInter.mpr fun b hB ↦ hs ⟨b, hB⟩ (hyV _)
    rw [he, mem_singleton_iff] at hym
    exact congrArg Subtype.val hym
  obtain ⟨C, hc, hC, hcnt⟩ := isolate hk x.val hb V hv hxv heq
  let W (F : Finset C) : Set Carrier := Subtype.val ⁻¹' (⋂ c ∈ F, c.val)
  refine ⟨range W, ?_, ?_, mk_range_le.trans
    ((mk_finset_le_max_aleph0 C).trans (max_le hk hcnt))⟩
  · rintro _ ⟨F, rfl⟩
    have hx : x.val ∈ ⋂₀ C := hC.symm ▸ mem_singleton _
    exact ⟨(isOpen_biInter_finset fun c _ ↦ (hc _ c.property).2).preimage
      continuous_subtypeVal, mem_iInter₂.mpr fun c _ ↦ mem_sInter.mp hx _ c.property⟩
  intro U hU hxU
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  have hcov : Oᶜ ⊆ ⋃ c : C, c.valᶜ := by
    intro y hy
    by_contra h
    have hm : y ∈ ⋂₀ C := mem_sInter.mpr fun c hc ↦ by_contra fun hn ↦
      h (mem_iUnion.mpr ⟨⟨c, hc⟩, hn⟩)
    rw [hC, mem_singleton_iff] at hm
    exact hy (hm.symm ▸ (show x.val ∈ O from hxU))
  obtain ⟨F, hF⟩ := hO.isClosed_compl.isCompact.elim_finite_subcover
    (fun c : C ↦ c.valᶜ) (fun c ↦ (hc _ c.property).1.isOpen_compl) hcov
  refine ⟨W F, mem_range_self F, fun y hy ↦ ?_⟩
  by_contra hn
  obtain ⟨c, hF, hY⟩ := mem_iUnion₂.mp (hF (show y.val ∈ Oᶜ from hn))
  exact hY (mem_iInter₂.mp hy c hF)

theorem novak_pseudocharacter : 𝔠 ≤ pseudocharacter Carrier :=
  novak_tightness.trans ((tightness_le_character _).trans novak_character_le)

private theorem isolate_omitted (x : K) (hx : x ∉ underlying) :
    ∃ B : Set (Set K), (∀ b ∈ B, IsOpen b) ∧ ⋂₀ B = {x} ∧ #B ≤ lindelofDegree Carrier := by
  have h (y : Carrier) : ∃ V : Set K, IsClopen V ∧ x ∈ V ∧ V ⊆ {y.val}ᶜ :=
    shrink isClosed_singleton.isOpen_compl (fun he ↦ hx (he.symm ▸ y.property))
  choose V hv hxv hs using h
  let U := fun y : Carrier ↦ (Subtype.val ⁻¹' (V y)ᶜ : Set Carrier)
  have hcov : (⋃ y, U y) = Set.univ := eq_univ_iff_forall.mpr fun y ↦
    mem_iUnion.mpr ⟨y, fun h ↦ hs y h rfl⟩
  obtain ⟨s, hcnt, he⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl
    (fun y ↦ (hv y).1.isOpen_compl.preimage continuous_subtypeVal) hcov
  rw [lift_id, lift_id] at hcnt
  obtain ⟨B, ho, hB, hb⟩ := isolate (aleph0_le_lindelofDegree _) x hcnt
    (fun y : s ↦ V y.val) (fun y ↦ hv _) (fun y ↦ hxv _) (by
      intro z hz hzV
      obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp
        (show (⟨z, hz⟩ : Carrier) ∈ ⋃ y ∈ s, U y by rw [he]; trivial)
      exact (hm (hzV ⟨y, hy⟩)).elim)
  exact ⟨B, fun b h ↦ (ho b h).2, hB, hb⟩

theorem novak_lindelofDegree : 𝔠 ≤ lindelofDegree Carrier := by
  refine beta_nat_tightness.trans ((tightness_le_character _).trans
    ((character_le_pseudocharacter_of_compact _).trans ?_))
  rw [pseudocharacter_le_iff (aleph0_le_lindelofDegree _)]
  intro x
  by_cases hx : x ∈ underlying
  · rcases hx with ⟨n, rfl⟩ | hx
    · exact ⟨{{pure n}}, by simpa using isOpen_singleton_pure ℕ n,
        sInter_singleton _, (le_aleph0_iff_set_countable.mpr
          (countable_singleton _)).trans (aleph0_le_lindelofDegree _)⟩
    have he : extension x ∉ underlying := by
      rintro (h | h)
      · exact disjoint_left.mp selected_disjoint_principals hx
          ((extension_mem_principals_iff _).mp h)
      · exact disjoint_left.mp selected_disjoint_image h ⟨x, hx, rfl⟩
    obtain ⟨B, ho, hB, hb⟩ := isolate_omitted (extension x) he
    refine ⟨Set.preimage extension '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, h, rfl⟩
      exact (ho _ h).preimage continuous_extension
    rw [sInter_image, ← preimage_sInter, hB]
    ext y
    exact extension_involutive.injective.eq_iff
  exact isolate_omitted x hx

assert_standard_axioms novak_pseudocharacter
assert_standard_axioms novak_lindelofDegree

end TopologyByExample.Cardinals.Standard
