/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Alternate
public import TopologyByExample.Forcing.TightnessModels.FreeStages
public import TopologyByExample.Forcing.TightnessModels.FamilyPoset
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.BoundedQSet.Tasks
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.TightnessModels.FreeStages

/-!
# Uniformising towers in iterations which localize functions

We use the posets which code relations on the differences of a tower at stages without a task of an
iteration of splitting posets. The posets localize functions, so the families given by the codes
avoid slaloms at all stages. If all codes are used at arbitrarily late stages, then there is a
uniformising tower in the last model. The other iterands may add unbounded reals, since the tower
is not required to have large gaps.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelCoding

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation
open TowerCoding (ServesFreeStages towerStages towerStages_mem mem_towerStages)
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding part part_mem

variable {M : CTM.{u}} (K : ClubData M.carrier) {σ s b b' : ZFSet.{u}}
  (hσ : Width M.carrier Num.s σ) (hs : Width M.carrier Num.s' s) (hb : b ∈ M.carrier)
  (hb' : b' ∈ M.carrier)

/-- The iteration of the posets for the codes given by `b'`. -/
noncomputable abbrev clubSpec : CSIterSpec M (aleph2In M.carrier) := (K.described hσ hs).spec hb'

/-- The iteration which uses the posets for codes, and the iterands of `W` at the other stages. -/
noncomputable def withClubs (W : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix (clubSpec K hσ hs hb') W (towerStages_mem hb')

variable {F : SplittingPoset M} {W : CSIterSpec M (aleph2In M.carrier)}

/-- The posets for codes can be used together with splitting posets. -/
theorem isPartner_clubSpec (h𝒲 : F.𝒲 = widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier) : F.IsPartner (clubSpec K hσ hs hb') where
  pic := (K.described hσ hs).supplies_spec hb' fun _ hN _ _ hc hg ↦ K.isPicIn hN hc hg
  localizes := (K.described hσ hs).supplies_spec hb' fun _ hN _ _ hc hg ↦ by
    rw [h𝒲, h𝓑]
    exact K.localizes hN hc hg
  small _ _ hcc hs' := by
    have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
    have hF := finSeqs_mem_of_mem (M := M.carrier) hω
    exact (K.described hσ hs).names_small hcc hs'
      (fun t ht ↦ small_trans (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular
        omega_mem_aleph2 omega_small) (Params.full_sub ht))
      (hasInjectionIn_trans Params.full_mem hF aleph1In_mem
        (hasInjectionIn_of_subset Params.full_mem Params.full_sub)
          (hasInjectionIn_trans hF hω aleph1In_mem isCountableIn_finSeqs_omega
            (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1))))
  rows p hpM hp := (K.described hσ hs).supplies_spec hb' fun _ hN _ _ hc hg ↦
    rowPreservingOn_intervals (K.isPicIn hN hc hg).proper (K.bounding hN hc hg) (hN hpM) hp

/-- The posets for codes are almost bounding. -/
theorem isCompanion_clubSpec (h𝒲 : F.𝒲 = widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier) :
    FiniteNorm.IsCompanion F (clubSpec K hσ hs hb') where
  toIsLocalizing := (isPartner_clubSpec K hσ hs hb' h𝒲 h𝓑).toIsLocalizing
  almostBounding := (K.described hσ hs).supplies_spec hb' fun _ hN _ _ hc hg ↦
    .of_givesBounding (K.bounding hN hc hg)

/-- A property of the posets for codes and of the iterands of `W` is supplied by the mixed
iteration. -/
theorem supplies_withClubs {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies (clubSpec K hσ hs hb') Φ) (h' : Supplies W Φ) :
    Supplies (withClubs K hσ hs hb' W) Φ :=
  CreatureTower.supplies_mix _ h h'

/-- The iterands preserve Souslin trees if those of `W` do. -/
theorem supplies_withClubs_preservesSouslin (h : Supplies W PreservesSouslin) :
    Supplies (withClubs K hσ hs hb' W) PreservesSouslin :=
  supplies_withClubs K hσ hs hb' ((K.described hσ hs).supplies_spec hb' fun _ hN _ _ hc hg ↦
    K.souslin hN hc hg) h

private theorem isLocalizing_withClubs (h𝒲 : F.𝒲 = widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier) (hW : F.IsLocalizing W) :
    F.IsLocalizing (withClubs K hσ hs hb' W) where
  pic := supplies_withClubs K hσ hs hb' (isPartner_clubSpec K hσ hs hb' h𝒲 h𝓑).pic hW.pic
  localizes := supplies_withClubs K hσ hs hb' (isPartner_clubSpec K hσ hs hb' h𝒲 h𝓑).localizes
    hW.localizes
  small γ P hcc hs' := by
    by_cases h : γ ∈ towerStages M b'
    · simp only [withClubs, mix, ite_eq_left h]
      exact (isPartner_clubSpec K hσ hs hb' h𝒲 h𝓑).small γ P hcc hs'
    · simp only [withClubs, mix, ite_eq_right h]
      exact hW.small γ P hcc hs'

/-- The posets for codes can be used together with a partner of the splitting posets. -/
theorem isPartner_withClubs (h𝒲 : F.𝒲 = widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier) (hW : F.IsPartner W) :
    F.IsPartner (withClubs K hσ hs hb' W) where
  toIsLocalizing := isLocalizing_withClubs K hσ hs hb' h𝒲 h𝓑 hW.toIsLocalizing
  rows p hpM hp := supplies_withClubs K hσ hs hb'
    ((isPartner_clubSpec K hσ hs hb' h𝒲 h𝓑).rows p hpM hp) (hW.rows p hpM hp)

/-- The posets for codes can be used together with a companion of the splitting posets. -/
theorem isCompanion_withClubs (h𝒲 : F.𝒲 = widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier) (hW : FiniteNorm.IsCompanion F W) :
    FiniteNorm.IsCompanion F (withClubs K hσ hs hb' W) where
  toIsLocalizing := isLocalizing_withClubs K hσ hs hb' h𝒲 h𝓑 hW.toIsLocalizing
  almostBounding := supplies_withClubs K hσ hs hb'
    (isCompanion_clubSpec K hσ hs hb' h𝒲 h𝓑).almostBounding hW.almostBounding

/-! ### The stages for codes -/

/-- Every small set with the element `∅` describes the poset of arbitrarily late stages. -/
@[expose] def ServesClubs (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ x ∈ PartitionForcing.Small M.carrier, ∅ ∈ x → ∀ α ∈ aleph2In M.carrier,
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ⊆ β ∧ entry b' β = x ∧ ∀ L
      (hL : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) L),
        (csIterStageQ M S hβ).eval hL =
          (K.described hσ hs).stagePoset _ hL hb' (trans aleph2In_mem hβ)

variable {S : CSIterSpec M (aleph2In M.carrier)}

/-- If `S` uses the iterands of the mixed iteration at the stages without a task, then every small
set with the element `∅` describes the poset of arbitrarily late stages of `S`. -/
theorem servesClubs_of_sameStage (hf : ServesFreeStages M b b')
    (hS : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage S (withClubs K hσ hs hb' W) β) : ServesClubs K hσ hs hb' S := by
  intro x hx h0 α hα
  obtain ⟨β, hβ, hαβ, hβb, hβb'⟩ := hf.2 x hx α hα
  refine ⟨β, hβ, hαβ, entry_eq hf.1 hβb', fun L hL ↦ ?_⟩
  have h := (hS β hβ hβb).trans
    (.mix_left (towerStages_mem hb') ((mem_towerStages hf.1 hβ hβb').mpr h0))
  exact (K.described hσ hs).eval_eq hb' (trans aleph2In_mem hβ) _ rfl _
    ((csIterStageQ_QP _ hβ).trans (congrFun₂ h.qp _ _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun₂ h.qle _ _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun₂ h.qone _ _)) hL

/-- If `S` uses the iterands of the mixed iteration at the stages without a task, then what `W`
supplies occurs at arbitrarily late stages of `S`. -/
theorem cofinally_of_sameStage_clubs (hf : ServesFreeStages M b b')
    (hS : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage S (withClubs K hσ hs hb' W) β)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hW : Supplies W Φ) : Cofinally S Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hβb, hβb'⟩ := hf.2 ∅ small_empty α hα
  refine ⟨β, hβ, hαβ, fun hβ L hL ↦ ?_⟩
  exact ((hS β hβ hβb).trans (.mix_right (towerStages_mem hb')
    (mt (mem_towerStages hf.1 hβ hβb').mp (ZFSet.notMem_empty _)))).stage hW hβ hL

/-! ### The last model -/

variable {G : Set ZFSet.{u}}

/-- **Separation in the last model.** The family of functions given by a set of indices and a
relation of the last model is split according to the set of indices. -/
private theorem exists_splits (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : ServesClubs K hσ hs hb' S)
    (hloc : ∀ β, ∀ hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier), ∀ L
      (hL : IsGeneric (csIterPoset M S hβ) L), LocalizesIn (widths M.carrier)
        (CreatureQSet.Bound M.carrier) M.carrier (M.extend _ hL).carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {C h : ZFSet.{u}}
    (hC : C ∈ (M.extend _ hG).carrier) (hh : h ∈ (M.extend _ hG).carrier)
    (hCI : C ⊆ aleph1In M.carrier) (hhK : h ⊆ triples M.carrier) :
    ∃ Δ ∈ (M.extend _ hG).carrier, Splits (aleph1In M.carrier)
      (clubFamily (aleph1In M.carrier) C h K.B K.f K.y) Δ C := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hωω := prod_mem hω hω
  have h3 : zfNat.{u} 2 ∈ M.carrier := TowerCoding.nat_mem 2
  let I := aleph1In M.carrier
  let Z := triples M.carrier
  have hZM : Z ∈ M.carrier := prod_mem h1 hωω
  have hL : I ∪ Z ∈ M.carrier := union_mem h1 hZM
  let V := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have hω1 : ZFSet.omega ⊆ I := omega_subset_alephNatIn 1
  have hsm {i} (hi : i ∈ I) : i ∈ PartitionForcing.Small M.carrier :=
    ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)
  have hn1 : zfNat.{u} 1 ∈ V := TowerCoding.nat_mem 1
  let X := ZFSet.pairSep (fun z n ↦ (n = ∅ ∧ z ∈ C) ∨ (n = zfNat 1 ∧ z ∈ h)) (I ∪ Z) (zfNat 2)
  have hX : X ∈ V := pairSep_mem (by zfdef) (hsub hL) (hsub h3)
  have hI1 : HasInjectionIn M.carrier I I := hasInjectionIn_of_subset h1 fun _ h ↦ h
  have hII := hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hω1
  have hZ1 : HasInjectionIn M.carrier Z I := hasInjectionIn_trans hZM (prod_mem h1 h1) h1
    (hasInjectionIn_prod_map h1 hωω h1 h1 hI1 (hasInjectionIn_trans hωω hω h1
      hasInjectionIn_omega_prod_omega (hasInjectionIn_of_subset hω hω1))) hII
  have h31 : zfNat.{u} 2 ⊆ I := fun x hx ↦
    hω1 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hx)
  have hZ2 := prod_mem hL h3
  have hZ3 : HasInjectionIn M.carrier (ZFSet.prod (I ∪ Z) (zfNat 2)) I :=
    hasInjectionIn_trans hZ2 (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hL h3 h1 h1
      (hasInjectionIn_union_aleph1 h1 hZM hI1 hZ1) (hasInjectionIn_of_subset h3 h31)) hII
  obtain ⟨E, hE, ⟨-, -⟩, α, hα, hEX⟩ := exists_taskName hcc hPs hG hZ2 (fun z hz ↦ by
    obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
    refine small_pair ?_ (hsm (h31 hn))
    rcases ZFSet.mem_union.mp hx with hx | hx
    · exact hsm hx
    · obtain ⟨i, hi, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨k, hk, a, ha, rfl⟩ := ZFSet.mem_prod.mp hq
      exact small_pair (hsm hi) (small_pair (hsm (hω1 hk)) (hsm (hω1 ha)))) hZ3 hX
  have hEs : insert ∅ E ∈ PartitionForcing.Small M.carrier := small_insert small_empty hE
  obtain ⟨β, hβ, hαβ, hen, hev⟩ := hst _ hEs (ZFSet.mem_insert ∅ E) α hα
  have hK := PartitionForcing.generic_upTo hG hβ
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)
  let U := PartitionForcing.upTo (S := S) β G
  let N := (M.extend P hK).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have h1N : aleph1In N = I := PartitionForcing.iter_aleph1 hprop _ hK
  have hgK {p} : p ∈ genericSet P U ↔ p ∈ U := mem_genericSet hK.subset
  have hpair {p z : ZFSet.{u}} : ZFSet.pair p z ≠ ∅ := fun h ↦ by
    have : ({p} : ZFSet.{u}) ∈ ZFSet.pair p z := ZFSet.mem_pair.mpr (.inl rfl)
    exact ZFSet.notMem_empty _ (h ▸ this)
  -- The decoded sets.
  have key {z n : ZFSet.{u}} (hz : z ∈ I ∪ Z) (hn : n ∈ zfNat.{u} 2) :
      (∃ p ∈ genericSet P U, ZFSet.pair p (ZFSet.pair z n) ∈ entry b' β) ↔
        (n = ∅ ∧ z ∈ C) ∨ (n = zfNat 1 ∧ z ∈ h) := by
    have hXi : ZFSet.pair z n ∈ X ↔ (n = ∅ ∧ z ∈ C) ∨ (n = zfNat 1 ∧ z ∈ h) := by
      constructor
      · intro h
        obtain ⟨_, -, _, -, h, h'⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
        exact h'
      · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨z, hz, n, hn, rfl, h⟩
    rw [← hXi, hEX β hβ hαβ _ (ZFSet.pair_mem_prod.mpr ⟨hz, hn⟩), hen]
    exact exists_congr fun p ↦ and_congr hgK (ZFSet.mem_insert_iff.trans (or_iff_right hpair))
  have h01 : (∅ : ZFSet.{u}) ≠ zfNat 1 := fun h ↦
    absurd (zfNat_injective (a₁ := 0) (a₂ := 1) h) (by omega)
  have h0n : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 :=
    show zfNat.{u} 0 ∈ zfNat 2 from zfNat_mem_iff.mpr (by omega)
  have h1n : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have hCd : target I (entry b' β) (genericSet P U) = C := ZFSet.ext fun i ↦ by
    refine ZFSet.mem_sep.trans ⟨fun ⟨hi, h⟩ ↦ ?_, fun hi ↦ ⟨hCI hi, ?_⟩⟩
    · exact (((key (ZFSet.mem_union.mpr (.inl hi)) h0n).mp h).resolve_right fun h ↦ h01 h.1).2
    · exact (key (ZFSet.mem_union.mpr (.inl (hCI hi))) h0n).mpr (.inl ⟨rfl, hi⟩)
  have hhd : TowerCoding.part Z (zfNat 1) (entry b' β) (genericSet P U) = h := ZFSet.ext fun z ↦ by
    refine ZFSet.mem_sep.trans ⟨fun ⟨hz, h⟩ ↦ ?_, fun hz ↦ ⟨hhK hz, ?_⟩⟩
    · exact (((key (ZFSet.mem_union.mpr (.inr hz)) h1n).mp h).resolve_left fun h ↦ h01 h.1.symm).2
    · exact (key (ZFSet.mem_union.mpr (.inr (hhK hz))) h1n).mpr (.inr ⟨rfl, hz⟩)
  -- The generic object of the stage splits the family.
  obtain ⟨H, hH, hsubV⟩ := PartitionForcing.exists_step hG hβ
  have hcN : entry b' β ∈ N := hen.symm ▸ hMN (trans small_mem hEs)
  have hgN : genericSet P U ∈ N := genericSet_mem_genericExtension _ hK.toIsFilter
  have hfam : K.fam (entry b' β) (genericSet P U) = clubFamily I C h K.B K.f K.y := by
    unfold ClubData.fam
    rw [hCd, hhd]
  have hgood : K.Good N (entry b' β) (genericSet P U) := by
    obtain ⟨π, hπ⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_P
    refine ⟨h1N, K.tower.avoiding K.slaloms hMN h1N (target_mem (hMN h1) hcN hgN)
      ZFSet.sep_subset (TowerCoding.part_mem (hMN hZM) (TowerCoding.nat_mem 1) hcN hgN)
      (hloc β _ _ hK) (fun _ hb ↦ hb.pow) bound_P hπ hs grows_s'
      (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n)) wide_s' hσ fun _ ↦ le_rfl⟩
  revert hH
  rw [hev U hK]
  intro hH hsubV
  obtain ⟨Δ, hΔ, h'⟩ := K.splits (N := M.extend P hK) hMN hcN hgN hgood H hH
  rw [hfam, hCd] at h'
  exact ⟨Δ, hsubV hΔ, h'⟩

/-- **A uniformising tower in the last model.** The iteration localizes functions, and every small
set describes the poset of arbitrarily late stages. -/
theorem existsUniformisingTowerIn_of_servesClubs (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : ServesClubs K hσ hs hb' S)
    (hloc : ∀ β, ∀ hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier), ∀ L
      (hL : IsGeneric (csIterPoset M S hβ) L), LocalizesIn (widths M.carrier)
        (CreatureQSet.Bound M.carrier) M.carrier (M.extend _ hL).carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsUniformisingTowerIn (M.extend _ hG).carrier := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := PartitionForcing.iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  obtain ⟨A, hA, hAt, h⟩ := K.tower.exists_tower
  refine ⟨A, hsub hA, hAt _ hsub h1, fun C hC hCc hCs g hg ↦ ?_⟩
  have hCI : C ⊆ aleph1In M.carrier := h1 ▸ hCc.1
  obtain ⟨h', hh', hh'K, hW⟩ := h _ hsub C hCI hCs g hg
  obtain ⟨Δ, hΔ, hs'⟩ := exists_splits K hσ hs hb' hprop hcc hPs hst hloc hG hC hh' hCI hh'K
  exact hW _ subset_rfl Δ hΔ hs'

/-- The iterations of splitting posets with localizing iterands localize functions at all
stages. -/
theorem localizesIn_withSplitting (h𝒲 : F.𝒲 = widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier) {T : CSIterSpec M (aleph2In M.carrier)}
    (hT : F.IsLocalizing T) {β : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {L : Set ZFSet.{u}}
    (hL : IsGeneric (csIterPoset M (F.withSplitting hb T) hβ) L) :
    LocalizesIn (widths M.carrier) (CreatureQSet.Bound M.carrier) M.carrier
      (M.extend _ hL).carrier := by
  rw [← h𝒲, ← h𝓑]
  exact localizesIn_iteration F.bound_width F.bound_pow ⟨_, F.bound_P⟩ (hT.allPic hb).proper
    (fun γ hγ L hL H hH ↦ F.withSplitting_stage hb
      (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.localizes N hN hd hg) hT.localizes hγ hL H hH)
    (ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)) hβ hL

/-- **A uniformising tower together with an uncountable `Q`-set.** The iteration of splitting posets
uses the posets for codes at the stages without a task. -/
theorem existsUniformisingTowerIn_withSplitting (hCH : CHIn M.carrier)
    (h𝒲 : F.𝒲 = widths M.carrier) (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier)
    {T : CSIterSpec M (aleph2In M.carrier)} (hT : F.IsLocalizing T) (hf : ServesFreeStages M b b')
    (hS : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage (F.withSplitting hb T) (withClubs K hσ hs hb' W) β)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G) :
    ExistsUniformisingTowerIn (M.extend _ hG).carrier :=
  existsUniformisingTowerIn_of_servesClubs K hσ hs hb' (hT.allPic hb).proper
    ((hT.allPic hb).aleph2CC hCH) (hT.small_conditions hb hCH)
    (servesClubs_of_sameStage K hσ hs hb' hf hS)
    (fun _ hβ _ hL ↦ localizesIn_withSplitting hb h𝒲 h𝓑 hT hβ hL) hG

end TopologyByExample.Forcing.LevelCoding
