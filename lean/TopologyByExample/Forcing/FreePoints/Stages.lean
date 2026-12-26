/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreePoints.LimitStages
public import TopologyByExample.Forcing.FarRelationRows.AtStages
public import TopologyByExample.Forcing.FreePoints.Iterand
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperTreeAxiom.Transfer
import TopologyByExample.Forcing.RandomGuess.TotallyProper
import TopologyByExample.Forcing.SequentialModels.SizeBound
import TopologyByExample.Forcing.Universe.Partition

/-!
# Free sets of points and free sequences in one model

We use the iteration for free sequences and Souslin's hypothesis, and three steps after each limit
stage we add uncountable free sets of points to all point families. The three posets between add no
sequences of elements of the model of the limit stage. So the point families of this model are still
point families when the free sets are added.

`freeSets_profile` gives, for each iterand which adds reals, satisfies the isomorphism
condition, has small conditions and only row preserving copies, a model in which every point family
has an uncountable free set of points, every splitting relation of being far has a free sequence of
length `ω₁`, every increasing `ω₁`-tower has two classes of steps which no set separates, there are
no Souslin trees and no uncountable `Q`-sets, and `𝔠 = 2^ℵ₁ = ℵ₂` and `𝔰 = 𝔟 = non(ℳ) = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct

open TransitiveModel ProperIteration StageReflect NamedOrder
open FarRelationRows
open RowHitting (TotallyProper)

/-! ### Posets without new sequences -/

/-- The poset adds no sequences of elements of sets in the ground model. -/
def NoSequences (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∀ Z ∈ N.carrier, ∀ f ∈ (N.extend Q hH).carrier,
    ZFSet.IsFunc ZFSet.omega Z f → f ∈ N.carrier

theorem noSequences_of_totallyProper {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : TotallyProper N.carrier Q) : NoSequences N Q := fun _ hH _ hZ _ hf hfZ ↦
  (RandomGuess.hasMasters_of_totallyProper h).sequence_mem hH hZ hf hfZ

theorem passesToCopies_noSequences : PassesToCopies.{u} NoSequences := by
  intro N R Q π C h H hH Z hZ f hf hfZ
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  exact h H' hH' Z hZ f (he ▸ hf) hfZ

theorem passesToCopies_addsFreeSets : PassesToCopies.{u} AddsFreeSets := by
  intro N R Q π C h hCH T hT F hF hTF H hH
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  exact he ▸ h hCH T hT F hF hTF H' hH'

/-- A point family remains a point family if there are no new sequences. -/
theorem _root_.TopologyByExample.Forcing.IsPointFamilyIn.mono {N N' : Set ZFSet.{u}}
    {T F : ZFSet.{u}} (h : IsPointFamilyIn N T F) (hT : T ∈ N) (hF : F ∈ N)
    (hs : ∀ Z ∈ N, ∀ f ∈ N', ZFSet.IsFunc ZFSet.omega Z f → f ∈ N) : IsPointFamilyIn N' T F :=
  { h with
    cluster := fun s hsN hf ↦ h.cluster s (hs T hT s hsN hf) hf
    not_covered := fun a ha hf ↦ h.not_covered a (hs F hF a ha hf) hf }

/-! ### Small conditions -/

/-- Small sets remain small in generic extensions. -/
theorem small_extend {M : CTM.{u}} (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    PartitionForcing.Small M.carrier ⊆ PartitionForcing.Small (M.extend P hG).carrier := by
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  intro x hx
  have hxM := trans PartitionForcing.small_mem hx
  have ht := tc_mem hxM
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  obtain ⟨e, he, hi⟩ := PartitionForcing.small_size hx
  have h : HasInjectionIn (M.extend P hG).carrier (aleph1In M.carrier)
      (aleph1In (M.extend P hG).carrier) :=
    hasInjectionIn_of_subset (hs h1) (aleph1In_subset_of_subset hs)
  exact (mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In).mpr ⟨hs hxM, _,
    aleph1In_mem_aleph2In, hasInjectionIn_trans (hs ht) (hs h1) aleph1In_mem ⟨e, hs he, hi⟩ h⟩

variable {M : CTM.{u}}

/-- The conditions of the chosen orders are small. -/
theorem supplies_choice_small {X : ZFSet.{u}} (E : Choice M X) : Supplies E.orders.spec fun N Q ↦
    Q.P ⊆ PartitionForcing.Small N.carrier :=
  supplies_of_form _ fun _ _ P _ _ hG _ _ _ _ _ _ hx ↦
    small_extend P hG (E.X_small (mem_orderPoset.mp hx).1)

/-! ### The stages -/

variable (M) in
/-- The stages which come three steps after a stage without a largest element. -/
def fourths : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ γ ∈ thirds M, γ ∈ β ∧ ∀ w ∈ β, w = γ ∨ w ∈ γ) (aleph2In M.carrier)

theorem fourths_mem : fourths M ∈ M.carrier := by
  have h := thirds_mem (M := M)
  exact sep_mem_of_definable (by zfdef) aleph2In_mem

theorem succ_mem_fourths {γ : ZFSet.{u}} (hs : insert γ γ ∈ aleph2In M.carrier) :
    insert γ γ ∈ fourths M ↔ γ ∈ thirds M := by
  refine ZFSet.mem_sep.trans ((and_iff_right hs).trans ⟨?_, fun h ↦
    ⟨γ, h, ZFSet.mem_insert _ _, fun w hw ↦ ZFSet.mem_insert_iff.mp hw⟩⟩)
  rintro ⟨γ', h, hγ, hm⟩
  exact eq_of_last hγ hm ▸ h

/-- Above each stage there is a stage which is of none of the four kinds. -/
theorem exists_other_stage {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∉ limits M ∧ β ∉ nexts M ∧ β ∉ thirds M ∧
      β ∉ fourths M := by
  have hsub (x : ZFSet.{u}) : x ⊆ insert x x := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have h1 := succ_mem hα
  have h2 := succ_mem h1
  have h3 := succ_mem h2
  have h4 := succ_mem h3
  exact ⟨_, h4, (hsub _).trans ((hsub _).trans ((hsub _).trans (hsub _))), succ_notMem_limits,
    fun h ↦ noLast_succ _ ((succ_mem_nexts h4).mp h),
    fun h ↦ noLast_succ _ ((succ_succ_mem_thirds h4).mp h),
    fun h ↦ noLast_succ _ ((succ_succ_mem_thirds h3).mp ((succ_mem_fourths h4).mp h))⟩

/-! ### The iteration -/

variable (B : FarRelationRows.Book M) (A : CSIterSpec M (aleph2In M.carrier))

/-- The iterand which adds free sets of points at the stages of the fourth kind. -/
def withSets : CSIterSpec M (aleph2In M.carrier) := mix (freeingChoice M).orders.spec A fourths_mem

/-- **The iteration.** -/
abbrev freeSets : CSIterSpec M (aleph2In M.carrier) := withFree B (withTree B (withSets A))

variable {B A}

theorem supplies_withSets_isPicIn (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) :
    Supplies (withSets A) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_mix _ (isFreeing_freeingChoice M).pic hA

theorem supplies_withSets_small
    (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier) :
    Supplies (withSets A) fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier :=
  supplies_mix _ (supplies_choice_small _) hs

theorem allPic_freeSets (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) :
    AllPic (freeSets B A) :=
  allPic_withFree B (supplies_withTree_isPicIn (supplies_withSets_isPicIn hA))

section Final

variable (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hGCH : GCHIn M.carrier)
  (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier)

include hA hGCH hs

/-- At the stages of the third kind there are no new sequences. -/
theorem noSequences_third {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (h : β ∉ limits M)
    (h' : β ∉ nexts M) (ht : β ∈ thirds M) {K : Set ZFSet.{u}}
    (hK : IsGeneric (poset (S := freeSets B A) hβ) K) :
    NoSequences (M.extend _ hK) ((csIterStageQ M (freeSets B A) hβ).eval hK) := by
  have hA' := supplies_withTree_isPicIn (B := B) (supplies_withSets_isPicIn hA)
  have hs' : Supplies (withTree B (withSets A)) fun N Q ↦
      Q.P ⊆ PartitionForcing.Small N.carrier :=
    supplies_mix _ (supplies_choice_small _) (supplies_withSets_small hs)
  obtain ⟨hcc, hsm, hpw, -, -, h2⟩ := stage_facts (allPic_withFree B hA') hGCH
    (small_withFree B hA' hGCH) hβ hK
  obtain ⟨Q, -, h₁, h₂, h₃⟩ :=
    (withTree B (withSets A)).stage_forced β hβ (poset (S := freeSets B A) hβ) rfl
  have h₁' := h₁
  have h₂' := h₂
  have h₃' := h₃
  simp only [withTree, mix, ite_eq_left ht] at h₁' h₂' h₃'
  have hQ := supplies_guess_isPicIn pure_longChainF B β hβ _ rfl Q h₁' h₂' h₃' K hK
  rw [eval_rest hβ hK h h']
  obtain ⟨π, C⟩ := exists_isCopy hβ _ rfl hK hcc hsm hpw h2 Q h₁ h₂ (hs' β hβ _ rfl Q h₁ h₂ h₃ K hK)
  exact passesToCopies_noSequences _ _ _ _ C (noSequences_of_totallyProper hQ.2)

/-- **The iterand at the stages of the fourth kind adds free sets of points.** -/
theorem addsFreeSets_fourth {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (h : β ∉ limits M)
    (h' : β ∉ nexts M) (ht : β ∉ thirds M) (hf : β ∈ fourths M) {K : Set ZFSet.{u}}
    (hK : IsGeneric (poset (S := freeSets B A) hβ) K) :
    AddsFreeSets (M.extend _ hK) ((csIterStageQ M (freeSets B A) hβ).eval hK) := by
  have hA' := supplies_withTree_isPicIn (B := B) (supplies_withSets_isPicIn hA)
  have hs' : Supplies (withTree B (withSets A)) fun N Q ↦
      Q.P ⊆ PartitionForcing.Small N.carrier :=
    supplies_mix _ (supplies_choice_small _) (supplies_withSets_small hs)
  obtain ⟨hcc, hsm, hpw, -, -, h2⟩ := stage_facts (allPic_withFree B hA') hGCH
    (small_withFree B hA' hGCH) hβ hK
  obtain ⟨Q, -, h₁, h₂, h₃⟩ :=
    (withTree B (withSets A)).stage_forced β hβ (poset (S := freeSets B A) hβ) rfl
  rw [eval_rest hβ hK h h']
  obtain ⟨π, C⟩ := exists_isCopy hβ _ rfl hK hcc hsm hpw h2 Q h₁ h₂ (hs' β hβ _ rfl Q h₁ h₂ h₃ K hK)
  refine passesToCopies_addsFreeSets _ _ _ _ C ((isFreeing_freeingChoice M).free β hβ _ rfl hcc hsm
    Q ?_ ?_ ?_ K hK (iter_aleph1 (allPic_withFree B hA').proper (ZFSet.mem_insert_of_mem _ hβ) hK))
  · exact h₁.trans (by simp only [withTree, withSets, mix, ite_eq_right ht, ite_eq_left hf]; rfl)
  · exact h₂.trans (by simp only [withTree, withSets, mix, ite_eq_right ht, ite_eq_left hf]; rfl)
  · exact h₃.trans (by simp only [withTree, withSets, mix, ite_eq_right ht, ite_eq_left hf]; rfl)

/-- **Arbitrarily late stages.** Every property supplied by `A` which passes to copies holds at
arbitrarily late stages of the iteration. -/
theorem cofinally_freeSets {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hΦ : Supplies A Φ) (hc : PassesToCopies Φ) : Cofinally (freeSets B A) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, h, h', ht, hf⟩ := exists_other_stage hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  have hA' := supplies_withTree_isPicIn (B := B) (supplies_withSets_isPicIn hA)
  obtain ⟨hcc, hsm, hpw, -, -, h2⟩ := stage_facts (allPic_withFree B hA') hGCH
    (small_withFree B hA' hGCH) hβ hK
  obtain ⟨Q, -, h₁, h₂, h₃⟩ :=
    (withTree B (withSets A)).stage_forced β hβ (poset (S := freeSets B A) hβ) rfl
  have h₁' := h₁
  have h₂' := h₂
  simp only [withTree, withSets, mix, ite_eq_right ht, ite_eq_right hf] at h₁' h₂' h₃
  rw [eval_rest hβ hK h h']
  obtain ⟨π, C⟩ := exists_isCopy hβ _ rfl hK hcc hsm hpw h2 Q h₁ h₂
    (hs β hβ _ rfl Q h₁' h₂' h₃ K hK)
  exact hc _ _ _ _ C (hΦ β hβ _ rfl Q h₁' h₂' h₃ K hK)

/-- **Every point family of the last model has an uncountable free set of points.** -/
theorem pointFamiliesFreeIn_freeSets {G : Set ZFSet.{u}}
    (hG : IsGeneric (full (freeSets B A)) G) : PointFamiliesFreeIn (finalModel hG).carrier := by
  have hAll := allPic_freeSets (B := B) hA
  have hCH := gchIn_implies_chIn hGCH
  refine hAll.pointFamiliesFreeIn hCH hG fun α hα hb T hT F hF hTF ↦ ?_
  have hlast : NoLast α := fun y hy ↦ by
    have hyN := trans (ground_subset hG (trans aleph2In_mem hα)) hy
    obtain ⟨β, hβ, h⟩ := hb _ (singleton_mem hyN) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hy)
      (isCountableIn_singleton hyN)
    exact ⟨β, hβ, h (ZFSet.mem_singleton.mpr rfl)⟩
  have h1 := succ_mem hα
  have h2 := succ_mem h1
  have h3 := succ_mem h2
  have h4 := succ_mem h3
  have hl : α ∈ limits M := ZFSet.mem_sep.mpr ⟨hα, hlast⟩
  have hn : insert α α ∈ nexts M := (succ_mem_nexts h1).mpr hlast
  have ht := (succ_succ_mem_thirds h2).mpr hlast
  have hf := (succ_mem_fourths h3).mpr ht
  have hn2 := fun h ↦ noLast_succ _ ((succ_mem_nexts h2).mp h)
  have hn3 := fun h ↦ noLast_succ _ ((succ_mem_nexts h3).mp h)
  have ht3 := fun h ↦ noLast_succ _ ((succ_succ_mem_thirds h3).mp h)
  have hsub (x : ZFSet.{u}) : x ⊆ insert x x := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  -- The family remains a point family during three steps.
  have step {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
      (h : NoSequences (stage hG hβ) ((csIterStageQ M (freeSets B A) hβ).eval (generic_upTo hG hβ)))
      (hTF : T ∈ (stage hG hβ).carrier ∧ F ∈ (stage hG hβ).carrier ∧
        IsPointFamilyIn (stage hG hβ).carrier T F) :
      T ∈ (stage hG (succ_mem hβ)).carrier ∧ F ∈ (stage hG (succ_mem hβ)).carrier ∧
        IsPointFamilyIn (stage hG (succ_mem hβ)).carrier T F := by
    obtain ⟨H, hH, he⟩ := exists_split_upTo hG hβ (succ_mem hβ)
    have hm := stage_mono hG hβ (succ_mem hβ) (hsub β)
    obtain ⟨hT, hF, hTF⟩ := hTF
    refine ⟨hm hT, hm hF, hTF.mono hT hF fun Z hZ f hf hfZ ↦ ?_⟩
    rw [he] at hf
    exact h H hH Z hZ f hf hfZ
  obtain ⟨hT, hF, hTF⟩ := step h2 (noSequences_third hA hGCH hs h2 succ_notMem_limits hn2 ht _)
    (step h1 (noSequences_of_totallyProper (withFree_totallyProper h1 _ succ_notMem_limits hn))
      (step hα (noSequences_of_totallyProper (stage_limit (Φ := fun N Q ↦ TotallyProper N.carrier Q)
        hα _ supplies_inf_totallyProper hl)) ⟨hT, hF, hTF⟩))
  obtain ⟨H, hH, he⟩ := exists_split_upTo hG h3 h4
  obtain ⟨D, hD, hDT, hc, hDf⟩ := addsFreeSets_fourth hA hGCH hs h3 succ_notMem_limits hn3 ht3 hf
    (generic_upTo hG h3) (ProperIteration.csIter_ch _ hCH hAll h3 (generic_upTo hG h3))
      T hT F hF hTF H hH
  rw [← he] at hD hc
  have hsN := stage_subset hG h4
  refine ⟨D, hsN hD, hDT, fun hDc ↦ ?_, hDf⟩
  obtain ⟨e, he, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hD hc
  have he' : HasInjectionIn (finalModel hG).carrier (aleph1In (finalModel hG).carrier) D :=
    ⟨e, hsN he, stage_aleph1In_eq hG hAll h4 ▸ hei⟩
  exact not_isCountableIn_aleph1In (hasInjectionIn_trans aleph1In_mem (hsN hD) omega_mem he' hDc)

end Final

/-! ### Properties of all iterands -/

variable (B) in
/-- The small copies of the iterands have each property of totally proper posets which all copies of
the iterands of `A` have. -/
theorem supplies_copy_freeSets {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ N Q, TotallyProper N.carrier Q → Φ N Q) (hA : Supplies A (CopiesHave Φ)) :
    Supplies (copyChoice (withTree B (withSets A))).orders.spec Φ :=
  supplies_copy_of h (supplies_mix _ ((supplies_guess_isPicIn _ B).mono fun _ _ h ↦ .inl h.2)
    (supplies_mix _ ((isFreeing_freeingChoice M).total.mono fun _ _ ↦ .inl)
      (hA.mono fun _ _ h ↦ .inr h)))

variable (B) in
/-- **All iterands of the iteration have a property** if it holds for all totally proper posets and
for all copies of the iterands of `A`. -/
theorem atStages_freeSets {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ N Q, TotallyProper N.carrier Q → Φ N Q) (hA : Supplies A (CopiesHave Φ))
    (γ : ZFSet.{u}) (hγ : γ ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (csIterPoset M (freeSets B A) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (freeSets B A) hγ).eval hK) := by
  by_cases h1 : γ ∈ limits M
  · exact stage_limit (Φ := Φ) hγ hK (supplies_inf_totallyProper.mono fun N Q ↦ h N Q) h1
  by_cases h2 : γ ∈ nexts M
  · exact h _ _ (withFree_totallyProper hγ hK h1 h2)
  · exact stage_rest (Φ := Φ) hγ hK (supplies_copy_freeSets B h hA) h1 h2

/-- **Models with free sets for row preserving iterands.** Let `A` be an iterand over a model of GCH
with a book. Suppose that it adds reals, satisfies the isomorphism condition and has small
conditions, and that all its copies are row preserving. Suppose that `non(ℳ) = ℵ₁` implies in the
last model the values `d`, `c` and `P` for `𝔡 > ℵ₁`, `cov(ℳ) > ℵ₁` and for the existence of a
partition of Cantor space into `ℵ₁` closed sets. Then the last model has the corresponding profile
without Souslin trees and `Q`-sets, `2^ℵ₁ = 𝔠 = ℵ₂`, and it has the free sets of points, the free
sequences and the steps which no set separates. -/
theorem freeSets_profile (hGCH : GCHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier)
    (hr : Supplies A AddsReal)
    (hrow : Supplies A (CopiesHave fun N Q ↦ IndexedRows.RowPreserving N.carrier Q))
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (freeSets B A)) G) {d c P : Bool}
    (hv : MeagreUniformityEqAleph1In (finalModel hG).carrier →
      InvariantValues (finalModel hG).carrier true false d c false false P) :
    (UniverseProfile.withoutTree false true false d c false false P).Holds
        (finalModel hG).carrier ∧
      ContinuumEqAleph2In (finalModel hG).carrier ∧ PointFamiliesFreeIn (finalModel hG).carrier ∧
        SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
          UnseparatedStepsIn (finalModel hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hA₁ := supplies_withSets_isPicIn hA
  have hA' := supplies_withTree_isPicIn (B := B) hA₁
  have hAll := allPic_withFree B hA'
  have htp (N : CTM.{u}) (Q : ForcingPoset N.carrier) (h : TotallyProper N.carrier Q) :
      IndexedRows.RowPreserving N.carrier Q := IndexedRows.rowPreserving_of_totallyProper h
  have hrows := atStages_freeSets B (Φ := fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) htp hrow
  have hc := hAll.continuumEqAleph2In hCH hG
    (cofinally_freeSets hA hGCH hs hr passesToCopies_addsReal)
  have hn : MeagreUniformityEqAleph1In (finalModel hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
      (fun γ hγ K hK ↦ rowPreserving_of_indexed (hrows γ hγ K hK)) (ZFSet.mem_insert _ _) hG
  have hQ : ¬ ExistsQSetIn (finalModel hG).carrier :=
    not_existsQSetIn_withFree B hCH hA' (supplies_copy_freeSets B
      (Φ := fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) htp hrow) hG
  have hp : PowerAleph1EqContinuumIn (finalModel hG).carrier :=
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      (powersetIn_aleph1_le_of_size M _ hGCH (hAll.isProper_stage (ZFSet.mem_insert _ _))
        (hAll.aleph2CC hCH) (hasInjectionIn_trans (ForcingPoset.P_mem _)
          PartitionForcing.small_mem aleph2In_mem (hasInjectionIn_of_subset
            (ForcingPoset.P_mem _) (small_withFree B hA' hGCH)) (PartitionForcing.small_card hGCH))
        hG) hc.1
  obtain ⟨p, hpM, hp'⟩ := FarQSetRows.exists_isCoding M.carrier
  exact ⟨UniverseProfile.holds_withoutTree ((hv hn).cell_withoutTree false hc
      (iff_of_false Bool.false_ne_true (not_not_intro hp))) (noSouslinTree_withTree hA₁ hGCH hG) hQ,
    hc, pointFamiliesFreeIn_freeSets hA hGCH hs hG,
      splittingFarHasFreeSequenceIn_withFree B hA' hGCH hG,
    FarQSetRows.unseparatedStepsIn_finalModel hAll hCH hpM hp' (fun γ hγ K hK ↦
      rowPreserving_of_indexed (hrows γ hγ K hK) _) hG⟩

assert_standard_axioms freeSets_profile

end TopologyByExample.Forcing.PointProduct
