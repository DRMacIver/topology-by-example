/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Forcing.InternalForms.MartinTower
public import TopologyByExample.Theorems.CompletelyNormalTightness
import all TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
import TopologyByExample.Theorems.TowerPerfectlyNormal
import TopologyByExample.Theorems.UniverseProperties.SigmaCentredAxiom

/-!
# Towers with Martin's axiom for their posets

Let `A` be an increasing tower of length `ω₁` whose club posets satisfy, for all restrictions,
Martin's axiom for `ℵ₁` dense sets. Then the space `γ(A)` is completely normal, so some separable
completely normal compact Hausdorff space is not countably tight.

The restrictions of a `σ`-centred poset of a tower are `σ`-centred. So a `σ`-centred tower has this
property if `𝔱 > ℵ₁`.

The proofs of `completelyNormalSpace_gammaN_of_martinForRestrictedNSV` and
`isSigmaCentred_nsvRestricted` are parts of the proof of
`completelyNormalSpace_gammaN_of_maSigmaCentred_alephOne`, which follows from these two theorems.
That proof was written by Gemini (Google's AI model).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace OnePoint Order

namespace TopologyByExample.GammaNSpace

open OrdinalCombinatorics

variable {A : OmegaOne → Set ℕ}

/-- The restrictions of a `σ`-centred poset of a tower are `σ`-centred. -/
theorem isSigmaCentred_nsvRestricted {C : Set OmegaOne}
    (h : SetTheory.IsSigmaCentred (nsvPoset A C)) (S₀ S₁ : Set (nsvTriples C)) :
    SetTheory.IsSigmaCentred (nsvRestricted A C S₀ S₁) := by
  classical
  obtain ⟨𝒞, h𝒞cnt, h𝒞cen, h𝒞cov⟩ := h
  refine ⟨(fun c : Set (nsvPoset A C) ↦ Subtype.val ⁻¹' c) '' 𝒞,
    h𝒞cnt.image _, ?_, ?_⟩
  · rintro _ ⟨c, hc𝒞, rfl⟩ G hG
    have hGimg : ((G.image Subtype.val : Finset (nsvPoset A C)) : Set (nsvPoset A C)) ⊆ c := by
      intro x hx
      obtain ⟨q, hqG, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hx)
      exact hG (Finset.mem_coe.2 hqG)
    obtain ⟨r, hr⟩ := h𝒞cen c hc𝒞 (G.image Subtype.val) hGimg
    have hdisj : ∀ t₀ ∈ G.biUnion (fun q ↦ q.val.val.1),
        ∀ t₁ ∈ G.biUnion (fun q ↦ q.val.val.2),
          Disjoint (nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2)
            (nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2) := by
      intro t₀ ht₀ t₁ ht₁
      obtain ⟨q₀, hq₀G, ht₀q⟩ := Finset.mem_biUnion.1 ht₀
      obtain ⟨q₁, hq₁G, ht₁q⟩ := Finset.mem_biUnion.1 ht₁
      have hq₀r : q₀.val ≤ r := hr q₀.val (Finset.mem_image_of_mem _ hq₀G)
      have hq₁r : q₁.val ≤ r := hr q₁.val (Finset.mem_image_of_mem _ hq₁G)
      exact r.property t₀ (hq₀r.1 ht₀q) t₁ (hq₁r.2 ht₁q)
    let r' : nsvRestricted A C S₀ S₁ :=
      ⟨⟨(G.biUnion (fun q ↦ q.val.val.1), G.biUnion (fun q ↦ q.val.val.2)), hdisj⟩,
        fun t ht ↦ let ⟨q, _, htq⟩ := Finset.mem_biUnion.1 ht; q.property.1 t htq,
        fun t ht ↦ let ⟨q, _, htq⟩ := Finset.mem_biUnion.1 ht; q.property.2 t htq⟩
    exact ⟨r', fun q hqG ↦
      ⟨Finset.subset_biUnion_of_mem (fun q : nsvRestricted A C S₀ S₁ ↦ q.val.val.1) hqG,
        Finset.subset_biUnion_of_mem (fun q : nsvRestricted A C S₀ S₁ ↦ q.val.val.2) hqG⟩⟩
  · refine eq_univ_of_forall fun q ↦ ?_
    have hmem : q.val ∈ ⋃₀ 𝒞 := h𝒞cov ▸ mem_univ q.val
    obtain ⟨c, hc𝒞, hqc⟩ := mem_sUnion.1 hmem
    exact mem_sUnion.2 ⟨Subtype.val ⁻¹' c, ⟨c, hc𝒞, rfl⟩, hqc⟩

/-- If Martin's axiom for `ℵ₁` dense sets holds for all restrictions of the club posets of an
increasing `ω₁`-tower `A`, then `γ(A)` is completely normal. -/
theorem completelyNormalSpace_gammaN_of_martinForRestrictedNSV
    (hA : IsIncreasingOmega1Tower A)
    (hM : ∀ C : Set OmegaOne, IsClub C → MartinForRestrictedNSV A C) :
    CompletelyNormalSpace (GammaN A) := by
  classical
  have : T2Space (GammaN A) := t2Space hA
  refine ⟨fun E F hEF hFE ↦ separatedNhds_iff_disjoint.1 ?_⟩
  let W₀ : Set (GammaN A) := downSet A ⊥
  have hW₀o : IsOpen W₀ := isOpen_downSet hA ⊥
  have hW₀c : IsClosed W₀ := isClosed_basic hA ⊥ ⊥ ∅
  obtain ⟨U₀, V₀, hU₀o, hV₀o, hEU₀, hFV₀, hUV₀⟩ :=
    sep_in_downSet' hA ⊥ inter_subset_right inter_subset_right
      (hEF.mono (closure_mono inter_subset_left) inter_subset_left)
      (hFE.mono inter_subset_left (closure_mono inter_subset_left))
  suffices hrest : ∃ U₁ V₁ : Set (GammaN A), IsOpen U₁ ∧ IsOpen V₁ ∧
      E ∩ W₀ᶜ ⊆ U₁ ∧ F ∩ W₀ᶜ ⊆ V₁ ∧ Disjoint U₁ V₁ by
    obtain ⟨U₁, V₁, hU₁o, hV₁o, hEU₁, hFV₁, hUV₁⟩ := hrest
    refine ⟨(U₀ ∩ W₀) ∪ (U₁ ∩ W₀ᶜ), (V₀ ∩ W₀) ∪ (V₁ ∩ W₀ᶜ),
      (hU₀o.inter hW₀o).union (hU₁o.inter hW₀c.isOpen_compl),
      (hV₀o.inter hW₀o).union (hV₁o.inter hW₀c.isOpen_compl), ?_, ?_, ?_⟩
    · intro x hx
      by_cases hxW : x ∈ W₀
      · exact Or.inl ⟨hEU₀ ⟨hx, hxW⟩, hxW⟩
      · exact Or.inr ⟨hEU₁ ⟨hx, hxW⟩, hxW⟩
    · intro x hx
      by_cases hxW : x ∈ W₀
      · exact Or.inl ⟨hFV₀ ⟨hx, hxW⟩, hxW⟩
      · exact Or.inr ⟨hFV₁ ⟨hx, hxW⟩, hxW⟩
    · rw [disjoint_left]
      rintro x (⟨hxU, hxW⟩ | ⟨hxU, hxW⟩) (⟨hxV, hxW'⟩ | ⟨hxV, hxW'⟩)
      · exact disjoint_left.1 hUV₀ hxU hxV
      · exact hxW' hxW
      · exact hxW hxW'
      · exact disjoint_left.1 hUV₁ hxU hxV
  let E' : Set (GammaN A) := E ∩ W₀ᶜ
  let F' : Set (GammaN A) := F ∩ W₀ᶜ
  have hE'F' : Disjoint (closure E') F' :=
    hEF.mono (closure_mono inter_subset_left) inter_subset_left
  have hF'E' : Disjoint E' (closure F') :=
    hFE.mono inter_subset_left (closure_mono inter_subset_left)
  let E₁ : Set OmegaOne := {α : OmegaOne | idx α ∈ E'}
  let F₁ : Set OmegaOne := {α : OmegaOne | idx α ∈ F'}
  let E₀ : Set ℕ := {n : ℕ | nat n ∈ E'}
  let F₀ : Set ℕ := {n : ℕ | nat n ∈ F'}
  have hE₁_gt : ∀ α ∈ E₁, ⊥ < α := fun α hα ↦ by
    refine bot_lt_iff_ne_bot.2 fun hbot ↦ hα.2 ?_
    rw [hbot]; exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe ⊥, le_rfl⟩
  have hF₁_gt : ∀ α ∈ F₁, ⊥ < α := fun α hα ↦ by
    refine bot_lt_iff_ne_bot.2 fun hbot ↦ hα.2 ?_
    rw [hbot]; exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe ⊥, le_rfl⟩
  by_cases hE₁_bdd : BddAbove E₁
  · obtain ⟨β₀, hβ₀⟩ := hE₁_bdd
    exact sep_of_bddAbove_ord' hA hE'F' hF'E' hβ₀
  by_cases hF₁_bdd : BddAbove F₁
  · obtain ⟨β₀, hβ₀⟩ := hF₁_bdd
    obtain ⟨V₁, U₁, hV₁o, hU₁o, hFV₁, hEU₁, hVU₁⟩ :=
      sep_of_bddAbove_ord' hA hF'E'.symm hE'F'.symm hβ₀
    exact ⟨U₁, V₁, hU₁o, hV₁o, hEU₁, hFV₁, hVU₁.symm⟩
  let C : Set OmegaOne := {α : OmegaOne | idx α ∈ closure E' ∧ idx α ∈ closure F'}
  have hC_closed : IsClosed C :=
    (isClosed_closure.preimage (continuous_idx hA)).inter
      (isClosed_closure.preimage (continuous_idx hA))
  have hC_club : IsClub C := isClub_common_closure' hA hE₁_bdd hF₁_bdd
  let S₀ : Set (nsvTriples C) :=
    {t | Disjoint (Ioc t.val.1 t.val.2.1) F₁ ∧
      Disjoint (nsvBasicSet A t.val.1 t.val.2.1 t.val.2.2) F₀}
  let S₁ : Set (nsvTriples C) :=
    {t | Disjoint (Ioc t.val.1 t.val.2.1) E₁ ∧
      Disjoint (nsvBasicSet A t.val.1 t.val.2.1 t.val.2.2) E₀}
  let Q : Type := nsvRestricted A C S₀ S₁
  let D₀ (α : OmegaOne) : Set Q := {p | ∃ t ∈ p.val.val.1, t.val.2.1 = α}
  let D₁ (β : OmegaOne) : Set Q := {p | ∃ t ∈ p.val.val.2, t.val.2.1 = β}
  have hD₀_cof : ∀ α ∈ E₁, IsCofinal (D₀ α) := fun α hα p ↦ by
    obtain ⟨t₀, ht₀α, hIoc, hNat, hdisj⟩ :=
      nsv_exists_extending_triple' hA hC_closed (hE₁_gt α hα)
        (fun hC ↦ disjoint_left.1 hF'E' hα hC.2) (disjoint_left.1 hF'E' hα) p.val.val.2
        (fun t ht ↦ disjoint_right.1 (p.property.2 t ht).1 hα)
    refine ⟨⟨⟨(insert t₀ p.val.val.1, p.val.val.2), fun s₀ hs₀ s₁ hs₁ ↦
      (Finset.mem_insert.1 hs₀).elim (fun h ↦ h ▸ hdisj s₁ hs₁)
        (fun hs₀' ↦ p.val.property s₀ hs₀' s₁ hs₁)⟩,
      fun s hs ↦ (Finset.mem_insert.1 hs).elim (fun h ↦ h ▸ ⟨hIoc, hNat⟩) (p.property.1 s),
      p.property.2⟩, ⟨t₀, Finset.mem_insert_self _ _, ht₀α⟩,
      ⟨Finset.subset_insert _ _, subset_rfl⟩⟩
  have hD₁_cof : ∀ β ∈ F₁, IsCofinal (D₁ β) := fun β hβ p ↦ by
    obtain ⟨t₁, ht₁β, hIoc, hNat, hdisj⟩ :=
      nsv_exists_extending_triple' hA hC_closed (hF₁_gt β hβ)
        (fun hC ↦ disjoint_right.1 hE'F' hβ hC.1) (disjoint_right.1 hE'F' hβ) p.val.val.1
        (fun t ht ↦ disjoint_right.1 (p.property.1 t ht).1 hβ)
    refine ⟨⟨⟨(p.val.val.1, insert t₁ p.val.val.2), fun s₀ hs₀ s₁ hs₁ ↦
      (Finset.mem_insert.1 hs₁).elim (fun h ↦ h ▸ (hdisj s₀ hs₀).symm)
        (fun hs₁' ↦ p.val.property s₀ hs₀ s₁ hs₁')⟩,
      p.property.1,
      fun s hs ↦ (Finset.mem_insert.1 hs).elim (fun h ↦ h ▸ ⟨hIoc, hNat⟩) (p.property.2 s)⟩,
      ⟨t₁, Finset.mem_insert_self _ _, ht₁β⟩, ⟨subset_rfl, Finset.subset_insert _ _⟩⟩
  let 𝒟 : Set (Set Q) := (D₀ '' E₁) ∪ (D₁ '' F₁)
  have h𝒟_cof : ∀ d ∈ 𝒟, IsCofinal d := by
    rintro d (⟨α, hα, rfl⟩ | ⟨β, hβ, rfl⟩)
    · exact hD₀_cof α hα
    · exact hD₁_cof β hβ
  have h𝒟_card : #𝒟 ≤ aleph 1 := by
    have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
    have h1 : #(D₀ '' E₁) ≤ aleph 1 :=
      calc #(D₀ '' E₁) ≤ #E₁ := Cardinal.mk_image_le
        _ ≤ #(univ : Set OmegaOne) := Cardinal.mk_le_mk_of_subset (subset_univ E₁)
        _ = aleph 1 := by rw [Cardinal.mk_univ, hΩ]
    have h2 : #(D₁ '' F₁) ≤ aleph 1 :=
      calc #(D₁ '' F₁) ≤ #F₁ := Cardinal.mk_image_le
        _ ≤ #(univ : Set OmegaOne) := Cardinal.mk_le_mk_of_subset (subset_univ F₁)
        _ = aleph 1 := by rw [Cardinal.mk_univ, hΩ]
    exact (Cardinal.mk_union_le _ _).trans
      ((add_le_add h1 h2).trans (Cardinal.add_eq_self (aleph0_le_aleph 1)).le)
  obtain ⟨G, hGfilt, hGmeet⟩ := hM C hC_club S₀ S₁ 𝒟 h𝒟_cof h𝒟_card
  let U : Set (GammaN A) :=
    (⋃ p ∈ G, ⋃ t ∈ p.val.val.1, basic A t.val.1 t.val.2.1 (Finset.range t.val.2.2)) ∪
      nat '' E₀
  let V : Set (GammaN A) :=
    (⋃ p ∈ G, ⋃ t ∈ p.val.val.2, basic A t.val.1 t.val.2.1 (Finset.range t.val.2.2)) ∪
      nat '' F₀
  refine ⟨U, V, ?_, ?_, ?_, ?_, ?_⟩
  · exact (isOpen_biUnion fun p _ ↦ isOpen_biUnion fun t _ ↦ isOpen_basic hA _ _ _).union
      (isOpen_image_nat hA E₀)
  · exact (isOpen_biUnion fun p _ ↦ isOpen_biUnion fun t _ ↦ isOpen_basic hA _ _ _).union
      (isOpen_image_nat hA F₀)
  · rintro (n | α) hx
    · exact Or.inr ⟨n, hx, rfl⟩
    · obtain ⟨p, hpG, t, ht, htα⟩ := hGmeet (D₀ α) (Or.inl ⟨α, hx, rfl⟩)
      refine Or.inl (mem_iUnion₂.2 ⟨p, hpG, mem_iUnion₂.2 ⟨t, ht, ?_⟩⟩)
      exact idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (htα ▸ t.property.1), le_of_eq htα.symm⟩
  · rintro (n | β) hx
    · exact Or.inr ⟨n, hx, rfl⟩
    · obtain ⟨p, hpG, t, ht, htβ⟩ := hGmeet (D₁ β) (Or.inr ⟨β, hx, rfl⟩)
      refine Or.inl (mem_iUnion₂.2 ⟨p, hpG, mem_iUnion₂.2 ⟨t, ht, ?_⟩⟩)
      exact idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (htβ ▸ t.property.1), le_of_eq htβ.symm⟩
  · rw [disjoint_left]
    rintro x (hxU | ⟨n, hnE₀, rfl⟩) (hxV | ⟨m, hmF₀, hEq⟩)
    · obtain ⟨p, hpG, hxU'⟩ := mem_iUnion₂.1 hxU
      obtain ⟨t₀, ht₀, hx₀⟩ := mem_iUnion₂.1 hxU'
      obtain ⟨q, hqG, hxV'⟩ := mem_iUnion₂.1 hxV
      obtain ⟨t₁, ht₁, hx₁⟩ := mem_iUnion₂.1 hxV'
      obtain ⟨r, -, hpr, hqr⟩ := hGfilt.2.1 p hpG q hqG
      have hd := r.val.property t₀ (hpr.1 ht₀) t₁ (hqr.2 ht₁)
      exact disjoint_left.1 (disjoint_basic_of_disjoint_nsvBasicSet' hA hd) hx₀ hx₁
    · subst hEq
      obtain ⟨p, hpG, hxU'⟩ := mem_iUnion₂.1 hxU
      obtain ⟨t₀, ht₀, hx₀⟩ := mem_iUnion₂.1 hxU'
      have hmem : m ∈ nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2 := by
        have := nat_mem_basic.1 hx₀; exact ⟨⟨this.1, this.2.1⟩, this.2.2⟩
      exact disjoint_left.1 (p.property.1 t₀ ht₀).2 hmem hmF₀
    · obtain ⟨p, hpG, hxV'⟩ := mem_iUnion₂.1 hxV
      obtain ⟨t₁, ht₁, hx₁⟩ := mem_iUnion₂.1 hxV'
      have hmem : n ∈ nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2 := by
        have := nat_mem_basic.1 hx₁; exact ⟨⟨this.1, this.2.1⟩, this.2.2⟩
      exact disjoint_left.1 (p.property.2 t₁ ht₁).2 hmem hnE₀
    · have hnm : n = m := nat_injective hEq.symm
      subst hnm
      exact disjoint_left.1 hE'F' (subset_closure hnE₀) hmF₀

end TopologyByExample.GammaNSpace

namespace TopologyByExample.OrdinalCombinatorics

open CardinalCharacteristics

/-- A tower whose posets satisfy Martin's axiom gives a separable completely normal compact
Hausdorff space which is not countably tight. -/
theorem ExistsMartinNSVTower.not_separableCompletelyNormalTightness (h : ExistsMartinNSVTower) :
    ¬SeparableCompletelyNormalTightness := by
  obtain ⟨A, hA, h⟩ := h
  exact not_separableCompletelyNormalTightness_iff.mpr ⟨A, hA,
    GammaNSpace.completelyNormalSpace_gammaN_of_martinForRestrictedNSV hA fun C hC ↦ (h C hC).2⟩

/-- If `𝔱 > ℵ₁`, then the posets of a `σ`-centred tower satisfy Martin's axiom for `ℵ₁` dense sets,
also after restriction. -/
theorem ExistsSigmaCentredNSVTower.existsMartinNSVTower (h : ExistsSigmaCentredNSVTower)
    (ht : ℵ₁ < towerNumber) : ExistsMartinNSVTower := by
  obtain ⟨A, hA, h⟩ := h
  refine ⟨A, hA, fun C hC ↦ ⟨h C hC, fun S₀ S₁ D hD hc ↦ ?_⟩⟩
  have : Nonempty (nsvRestricted A C S₀ S₁) :=
    ⟨⟨⟨(∅, ∅), fun _ ht ↦ by simp at ht⟩, fun _ ht ↦ by simp at ht, fun _ ht ↦ by simp at ht⟩⟩
  exact (SetTheory.martinsAxiomSigmaCentred_iff_cofinal (aleph 1)).1
    (SetTheory.martinsAxiomSigmaCentred_of_lt_pseudoIntersectionNumber (aleph0_le_aleph 1)
      (aleph_one_lt_pseudoIntersectionNumber_of_lt_towerNumber ht)) _
    (GammaNSpace.isSigmaCentred_nsvRestricted (h C hC) S₀ S₁) D hD hc

end TopologyByExample.OrdinalCombinatorics
