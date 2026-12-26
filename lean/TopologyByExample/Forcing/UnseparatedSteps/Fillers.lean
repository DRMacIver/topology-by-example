/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Alternate
public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.JointProfiles.QSets
public import TopologyByExample.Forcing.UnseparatedSteps.FreeBook
public import TopologyByExample.Forcing.UnseparatedSteps.TwoIterands
public import TopologyByExample.Forcing.UnseparatedSteps.FreeStages
import TopologyByExample.Forcing.CreatureModel.LocalTests
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import all TopologyByExample.Forcing.PartitionQSet.Codes

/-!
# Free sequences beside the posets which add `Q`-sets

The library has several iterations which add an uncountable `Q`-set. Each of them admits further
iterands at the stages without a task, if these keep the relevant properties of the ground model.
Totally proper posets with the isomorphism condition and small names have all these properties
(`IsFiller`), and mixtures inherit them. So we can use `guessStages B A` at these stages, for each
iterand `A` which is admitted.

The bookkeeping function must give no tasks at limit stages and at the stages after limit stages
(`IsClearBook`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration BoundedQSet FarRelationRows RowHitting
open CreatureModel ProperPreservation
open PartitionForcing hiding stagePoset
open PartitionForcing.Different

variable {M : CTM.{u}}

/-! ### The bookkeeping -/

/-- The bookkeeping function takes all small values at arbitrarily late free stages, and it gives no
tasks at limit stages and at the stages after limit stages. -/
structure IsClearBook (M : CTM.{u}) (b : ZFSet.{u}) : Prop where
  /-- The small values occur at late free stages. -/
  free : IsFreeBook M b
  /-- There are no tasks at the reserved stages. -/
  clear : ∀ β ∈ aleph2In M.carrier, β ∈ limits M ∨ β ∈ nexts M → ZFSet.pair β ∅ ∈ b

/-- There is such a function over a model of GCH. -/
theorem exists_isClearBook (hGCH : GCHIn M.carrier) : ∃ b ∈ M.carrier, IsClearBook M b := by
  obtain ⟨b₀, hb₀, hbf₀, hbs₀⟩ := PartitionForcing.exists_book hGCH
  obtain ⟨b, hb, hbf⟩ := exists_isFreeBook hb₀ hbf₀ hbs₀
  have h2 := aleph2In_mem (M := M.carrier)
  have h0 := empty_mem M.carrier
  have hl := limits_mem (M := M)
  have hn := nexts_mem (M := M)
  let R (β z : ZFSet.{u}) : Prop := ((β ∈ limits M ∨ β ∈ nexts M) ∧ z = ∅) ∨
    (¬ (β ∈ limits M ∨ β ∈ nexts M) ∧ ZFSet.pair β z ∈ b)
  let b' := ZFSet.pairSep R (aleph2In M.carrier) (PartitionForcing.Small M.carrier)
  have hb' : b' ∈ M.carrier := pairSep_mem (by unfold R; zfdef) h2 PartitionForcing.small_mem
  have hm {β z : ZFSet.{u}} : ZFSet.pair β z ∈ b' ↔ β ∈ aleph2In M.carrier ∧
      z ∈ PartitionForcing.Small M.carrier ∧ R β z := Filling.pair_mem_pairSep
  refine ⟨b', hb', ⟨⟨fun z hz ↦ ?_, fun β hβ ↦ ?_⟩, fun x hx α hα ↦ ?_⟩, fun β hβ h ↦
    hm.mpr ⟨hβ, small_empty, .inl ⟨h, rfl⟩⟩⟩
  · obtain ⟨β, hβ, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hβ, hx⟩
  · by_cases h : β ∈ limits M ∨ β ∈ nexts M
    · exact ⟨∅, hm.mpr ⟨hβ, small_empty, .inl ⟨h, rfl⟩⟩, fun z hz ↦
        ((hm.mp hz).2.2.resolve_right fun h' ↦ h'.1 h).2⟩
    · obtain ⟨z, hz, hu⟩ := hbf.1.2 β hβ
      exact ⟨z, hm.mpr ⟨hβ, (ZFSet.pair_mem_prod.mp (hbf.1.1 hz)).2, .inr ⟨h, hz⟩⟩, fun z' hz' ↦
        hu z' ((hm.mp hz').2.2.resolve_left fun h' ↦ h h'.1).2⟩
  · obtain ⟨β, hβ, hαβ, hfree, h⟩ := hbf.2 x hx α hα
    exact ⟨β, hβ, hαβ, hfree, hm.mpr ⟨hβ, hx, .inr ⟨fun h ↦ h.elim hfree.1 hfree.2.1, h⟩⟩⟩

namespace IsClearBook

variable {b : ZFSet.{u}} (hB : IsClearBook M b)

include hB

/-- The function takes all small values at arbitrarily late stages. -/
theorem isBookkeeping : IsBookkeeping M b :=
  ⟨hB.free.1, fun x hx α hα ↦
    let ⟨β, hβ, hαβ, _, h⟩ := hB.free.2 x hx α hα
    ⟨β, hβ, hαβ, h⟩⟩

/-- There are no tasks at limit stages and at the stages after limit stages. -/
theorem tasks_free : ∀ β ∈ tasks M b, β ∉ limits M ∧ β ∉ nexts M := by
  intro β hs
  have hβ := (ZFSet.mem_sep.mp hs).1
  have key (h : β ∈ limits M ∨ β ∈ nexts M) : False :=
    ((mem_tasks (isFunction_of_isFunc hB.free.1) hβ (hB.clear β hβ h)).mp hs).1 rfl
  exact ⟨fun h ↦ key (.inl h), fun h ↦ key (.inr h)⟩

/-- There are no sets to be coded at limit stages and at the stages after limit stages. -/
theorem codes_free : ∀ β ∈ PartitionQSet.codes M b, β ∉ limits M ∧ β ∉ nexts M := by
  intro β hs
  have hβ := (ZFSet.mem_sep.mp hs).1
  have key (h : β ∈ limits M ∨ β ∈ nexts M) : False := ZFSet.notMem_empty _
    ((PartitionQSet.mem_codes (isFunction_of_isFunc hB.free.1) hβ (hB.clear β hβ h)).mp hs).1
  exact ⟨fun h ↦ key (.inl h), fun h ↦ key (.inr h)⟩

/-- **Both further iterands occur at arbitrarily late stages**, if there is no task at the stages
at which the bookkeeping function gives the empty set or a set with the tag. -/
theorem cofinally (hb : b ∈ M.carrier) (F : FarRelationRows.Book M)
    {C A A' : CSIterSpec M (aleph2In M.carrier)} {s : ZFSet.{u}} (hs : s ∈ M.carrier)
    (h : ∀ β ∈ aleph2In M.carrier, ∀ x, ZFSet.pair β x ∈ b → x = ∅ ∨ tag ∈ x → β ∉ s)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hA : Supplies A Φ ∨ Supplies A' Φ) :
    Cofinally (mix C (guessStages F (twoIterands hb A A')) hs) Φ := by
  have hf := isFunction_of_isFunc hB.free.1
  have hm {β x : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hx : ZFSet.pair β x ∈ b) :
      β ∈ emptyStages M b ↔ x = ∅ :=
    ZFSet.mem_sep.trans ((and_iff_right hβ).trans
      ⟨fun h ↦ hf.2 _ _ _ hx h, fun h ↦ h ▸ hx⟩)
  intro α hα
  rcases hA with hA | hA
  · obtain ⟨β, hβ, hαβ, hfree, hx⟩ := hB.free.2 ∅ small_empty α hα
    have he := (hm hβ hx).mpr rfl
    have hst := sameStage_mix F (A := twoIterands hb A A') (C := C) hs
      (h β hβ _ hx (.inl rfl)) hfree.1 hfree.2.1
    have hst' : SameStage (mix C (guessStages F (twoIterands hb A A')) hs) A β := by
      simpa only [SameStage, twoIterands, mix, ite_eq_left he] using hst
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ hst'.supplied hA hβ hK⟩
  · obtain ⟨β, hβ, hαβ, hfree, hx⟩ :=
      hB.free.2 (ZFSet.pair ∅ ∅) (small_pair small_empty small_empty) α hα
    have ht : tag.{u} ∈ ZFSet.pair ∅ ∅ := ZFSet.mem_pair.mpr (.inl rfl)
    have he : β ∉ emptyStages M b := fun he ↦
      ZFSet.notMem_empty tag (((hm hβ hx).mp he).subset ht)
    have hst := sameStage_mix F (A := twoIterands hb A A') (C := C) hs
      (h β hβ _ hx (.inr ht)) hfree.1 hfree.2.1
    have hst' : SameStage (mix C (guessStages F (twoIterands hb A A')) hs) A' β := by
      simpa only [SameStage, twoIterands, mix, ite_eq_right he] using hst
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ hst'.supplied hA hβ hK⟩

/-- The free values are no tasks. -/
theorem notMem_tasks : ∀ β ∈ aleph2In M.carrier, ∀ x, ZFSet.pair β x ∈ b → x = ∅ ∨ tag ∈ x →
    β ∉ tasks M b := fun _ hβ _ hx h hs ↦
  let hs := (mem_tasks (isFunction_of_isFunc hB.free.1) hβ hx).mp hs
  h.elim hs.1 hs.2

/-- The free values are no sets to be coded. -/
theorem notMem_codes : ∀ β ∈ aleph2In M.carrier, ∀ x, ZFSet.pair β x ∈ b → x = ∅ ∨ tag ∈ x →
    β ∉ PartitionQSet.codes M b := fun _ hβ _ hx h hs ↦
  let hs := (PartitionQSet.mem_codes (isFunction_of_isFunc hB.free.1) hβ hx).mp hs
  h.elim (fun h ↦ ZFSet.notMem_empty _ (h ▸ hs.1)) hs.2

end IsClearBook

/-! ### Totally proper iterands -/

/-- The iterand is totally proper, satisfies the isomorphism condition, and has small names for its
conditions. -/
structure IsFiller (J : CSIterSpec M (aleph2In M.carrier)) : Prop where
  /-- The isomorphism condition. -/
  pic : Supplies J fun N Q ↦ IsPicIn N.carrier Q
  /-- No countable sequences are added. -/
  total : Supplies J fun N Q ↦ TotallyProper N.carrier Q
  /-- The names are small. -/
  small : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
    P.P ⊆ PartitionForcing.Small M.carrier →
      J.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier

/-- The names of the conditions in a mixture are small. -/
theorem mix_small {A A' : CSIterSpec M (aleph2In M.carrier)} {s : ZFSet.{u}} (hs : s ∈ M.carrier)
    (h : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
      P.P ⊆ PartitionForcing.Small M.carrier →
        A.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier)
    (h' : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
      P.P ⊆ PartitionForcing.Small M.carrier →
        A'.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier)
    (γ : ZFSet.{u}) (P : ForcingPoset M.carrier) (hcc : HasAleph2CC M.carrier P)
    (hP : P.P ⊆ PartitionForcing.Small M.carrier) :
    (mix A A' hs).stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier := by
  by_cases hγ : γ ∈ s
  · simpa only [mix, ite_eq_left hγ] using h γ P hcc hP
  · simpa only [mix, ite_eq_right hγ] using h' γ P hcc hP

/-- The infinite sets modulo finite sets. -/
theorem isFiller_inf : IsFiller (infChoice M).orders.spec :=
  ⟨supplies_inf_isPicIn, supplies_inf_totallyProper, fun _ P _ _ ↦
    (infChoice M).orders.names_small P⟩

/-- The iterand which adds free sequences. -/
theorem isFiller_free (F : FarRelationRows.Book M) : IsFiller (freeChoice F).orders.spec :=
  ⟨(supplies_free_isPicIn F).mono fun _ _ h ↦ h.1, (supplies_free_isPicIn F).mono fun _ _ h ↦ h.2,
    fun _ P _ _ ↦ (freeChoice F).orders.names_small P⟩

namespace IsFiller

variable {J : CSIterSpec M (aleph2In M.carrier)} (hJ : IsFiller J)

include hJ

/-- Fillers give bounding extensions. -/
theorem givesBounding : Supplies J GivesBounding :=
  hJ.total.mono fun _ _ ↦ PartitionPromise.givesBounding_of_totallyProper

/-- Fillers have the slalom property. -/
theorem suppliesSlalom : SuppliesSlalom J :=
  hJ.total.mono fun _ _ h _ hH ↦ slalom_of_totallyProper h hH

/-- Fillers can be used in iterations with `𝔡 = ℵ₁`. -/
theorem isBackdrop : IsBackdrop J := ⟨hJ.pic, hJ.givesBounding, hJ.small⟩

/-- Fillers preserve lines. -/
theorem preservesLines (C Ω B X : ZFSet.{u}) :
    Supplies J fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C Ω B X :=
  hJ.total.mono fun _ _ ↦ PartitionTight.preservesLines_of_totallyProper

/-- Fillers can be used together with splitting posets. -/
theorem isPartner (F : SplittingPoset M) : F.IsPartner J where
  pic := hJ.pic
  localizes β hβ P ho Q h₁ h₂ h₃ K hK H hH :=
    localizesIn_of_slalom (V := (M.extend P hK).carrier) (subset_genericExtension P hK.one_mem)
      (hJ.suppliesSlalom β hβ P ho Q h₁ h₂ h₃ K hK H hH) _ _
  small := hJ.small
  rows _ hpM hp := fun β hβ P ho Q h₁ h₂ h₃ K hK ↦
    rowPreservingOn_intervals (hJ.total β hβ P ho Q h₁ h₂ h₃ K hK).isProperIn
      (hJ.givesBounding β hβ P ho Q h₁ h₂ h₃ K hK) (subset_genericExtension P hK.one_mem hpM) hp

/-- Fillers can be used together with splitting posets and iterands which add unsplit reals. -/
theorem isCompanion (F : SplittingPoset M) : FiniteNorm.IsCompanion F J where
  toIsLocalizing := (hJ.isPartner F).toIsLocalizing
  almostBounding := hJ.givesBounding.mono fun _ _ ↦ .of_givesBounding

/-- Fillers can be used together with the coding posets for `non(ℳ) = ℵ₁ < 𝔡`. -/
theorem companion (D : RandomGuess.CodingGround M) : D.Companion J :=
  ⟨hJ.pic, hJ.total.mono fun _ _ ↦ RandomGuess.steps_totallyProper D.ground, hJ.small⟩

end IsFiller

/-! ### Mixtures -/

section Mixtures

variable {A A' : CSIterSpec M (aleph2In M.carrier)} {s : ZFSet.{u}} (hs : s ∈ M.carrier)

/-- Mixtures can be used in iterations with `𝔡 = ℵ₁`. -/
theorem isBackdrop_mix (h : IsBackdrop A) (h' : IsBackdrop A') : IsBackdrop (mix A A' hs) :=
  ⟨supplies_mix hs h.pic h'.pic, supplies_mix hs h.bounding h'.bounding,
    mix_small hs h.small h'.small⟩

/-- Mixtures can be used together with splitting posets. -/
theorem isPartner_mix {F : SplittingPoset M} (h : F.IsPartner A) (h' : F.IsPartner A') :
    F.IsPartner (mix A A' hs) where
  pic := supplies_mix hs h.pic h'.pic
  localizes := supplies_mix hs h.localizes h'.localizes
  small := mix_small hs h.small h'.small
  rows p hpM hp := supplies_mix hs (h.rows p hpM hp) (h'.rows p hpM hp)

/-- Mixtures can be used together with splitting posets and iterands which add unsplit reals. -/
theorem isCompanion_mix {F : SplittingPoset M} (h : FiniteNorm.IsCompanion F A)
    (h' : FiniteNorm.IsCompanion F A') : FiniteNorm.IsCompanion F (mix A A' hs) where
  pic := supplies_mix hs h.pic h'.pic
  localizes := supplies_mix hs h.localizes h'.localizes
  small := mix_small hs h.small h'.small
  almostBounding := supplies_mix hs h.almostBounding h'.almostBounding

/-- Mixtures can be used together with the coding posets for `non(ℳ) = ℵ₁ < 𝔡`. -/
theorem companion_mix {D : RandomGuess.CodingGround M} (h : D.Companion A)
    (h' : D.Companion A') : D.Companion (mix A A' hs) :=
  ⟨supplies_mix hs h.pic h'.pic, supplies_mix hs h.steps h'.steps, mix_small hs h.small h'.small⟩

end Mixtures

end TopologyByExample.Forcing.FarQSetRows
