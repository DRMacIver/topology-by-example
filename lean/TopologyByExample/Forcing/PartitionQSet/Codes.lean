/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.PartitionTight.OneStep
import TopologyByExample.Forcing.PartitionQSet.Preserve
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.Universe.Rows
import TopologyByExample.Forcing.Examples.ModelProfiles
import all TopologyByExample.Forcing.BoundedQSet.Separate
import all TopologyByExample.Forcing.BoundedQSet.Tasks

/-!
# The iteration with codes and another iterand

The bookkeeping function gives a set for each stage. If this set has the element `∅` and not the
element `{∅}`, then we use the forcing which codes the subset of `ω₁` described by the set. At the
other stages we use another iteration of proper bounding posets with small conditions. In the last
model there is an uncountable `Q`-set, and `𝔡 = ℵ₁` and `2^ℵ₁ = 𝔠 = ℵ₂`. If the other iterands have
the one-step preservation property for lines, then so do all iterands.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open TransitiveModel PartitionTight
open PartitionForcing hiding stagePoset
open BoundedQSet
open ProperIteration hiding upTo generic_upTo iter_aleph1 exists_step
open PartitionForcing.Different

variable {M : CTM.{u}} (D : Ground M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-! ### Separation in the last model -/

section Separation

variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- The iteration uses the coding forcing at all stages where the bookkeeping gives a set with the
element `∅` and without the element `{∅}`. -/
@[expose] def UsesCodes (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ β (hβ : β ∈ aleph2In M.carrier), ∀ c, ZFSet.pair β c ∈ b → ∅ ∈ c → tag ∉ c → ∀ K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
      (csIterStageQ M S hβ).eval hK = stagePoset M D _ hK hb (trans aleph2In_mem hβ)

/-- If the bookkeeping takes all small values arbitrarily late and new functions are dominated by
old ones, then all sets of indices can be separated in the last model. -/
theorem separates_of_codes (hD : Setting M.carrier D.B D.A D.e ∅)
    (hdom : ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) K
      (hK : IsGeneric (csIterPoset M S hβ) K), ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
        ∃ g ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n)
    (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : UsesCodes D hb S)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {Y : ZFSet.{u}}
    (hY : Y ∈ (M.extend _ hG).carrier) :
    ∃ P ∈ (M.extend _ hG).carrier, Separates (aleph1In M.carrier) D.A Y P := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have h0 := empty_mem M.carrier
  have hs0 : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem h0
  have hp0 := prod_mem h1 hs0
  let W := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hsm {i} (hi : i ∈ aleph1In M.carrier) : i ∈ PartitionForcing.Small M.carrier :=
    ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)
  have hX : ZFSet.prod (ZFSet.sep (· ∈ Y) (aleph1In M.carrier)) {∅} ∈ W :=
    prod_mem (sep_mem_of_definable (by zfdef) (hsub h1)) (hsub hs0)
  have hinj : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) {∅})
      (aleph1In M.carrier) := by
    refine hasInjectionIn_trans hp0 (prod_mem h1 h1) h1 (hasInjectionIn_of_subset hp0 ?_)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
    intro z hz
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mp hx ▸
      omega_subset_alephNatIn 1 ZFSet.omega_zero⟩
  obtain ⟨E, hE, ⟨-, hE1⟩, α, hα, hEY⟩ := exists_taskName hcc hPs hG hp0 (fun z hz ↦ by
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
    exact small_pair (hsm hi) (ZFSet.mem_singleton.mp hx ▸ small_empty)) hinj hX
  have hEs : insert ∅ E ∈ PartitionForcing.Small M.carrier := small_insert small_empty hE
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs _ hEs α hα
  have hK := generic_upTo hG hβ
  let P := csIterPoset M (S) (ZFSet.mem_insert_of_mem _ hβ)
  let K := upTo (S := S) β G
  let N := (M.extend P hK).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have h1N : aleph1In N = aleph1In M.carrier := iter_aleph1 hprop _ hK
  have hen : entry b β = insert ∅ E := entry_eq (isFunction_of_isFunc hbf) hbβ
  have hgK {p} : p ∈ genericSet P K ↔ p ∈ K := mem_genericSet hK.subset
  have hpair {p i : ZFSet.{u}} : ZFSet.pair p (ZFSet.pair i ∅) ≠ ∅ := fun h ↦ by
    have : ({p} : ZFSet.{u}) ∈ ZFSet.pair p (ZFSet.pair i ∅) := ZFSet.mem_pair.mpr (.inl rfl)
    exact ZFSet.notMem_empty _ (h ▸ this)
  have ht {i} (hi : i ∈ aleph1In M.carrier) :
      i ∈ target (aleph1In M.carrier) (entry b β) (genericSet P K) ↔ i ∈ Y := by
    refine (ZFSet.mem_sep.trans (and_iff_right hi)).trans ?_
    have := hEY β hβ hαβ (ZFSet.pair i ∅)
      (ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mpr rfl⟩)
    rw [ZFSet.pair_mem_prod, ZFSet.mem_sep] at this
    simp only [ZFSet.mem_singleton, and_true, hi, true_and] at this
    rw [this, hen]
    refine exists_congr fun p ↦ and_congr hgK ?_
    exact ZFSet.mem_insert_iff.trans (or_iff_right hpair)
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  have hev := (hst β hβ _ hbβ (ZFSet.mem_insert ∅ E)
    (fun h ↦ (ZFSet.mem_insert_iff.mp h).elim tag_ne_empty hE1) K hK).trans
    (mixPoset_code (hen.symm ▸ ZFSet.mem_insert ∅ E))
  have hSN : ∀ Z ∈ N, Setting N D.B D.A D.e Z := fun Z hZ ↦ ⟨hMN D.memB, hMN D.memA, hMN D.meme, hZ,
    hD.code, h1N.symm ▸ hD.tower.extend_of_dominated (hdom β _ K hK)⟩
  revert hH
  rw [hev]
  intro hH hsubW
  obtain ⟨P', hP', hs⟩ := (hSN _ (target_mem (hMN h1) (hen.symm ▸ hMN (trans small_mem hEs))
    (genericSet_mem_genericExtension _ hK.toIsFilter))).exists_separates (M.extend P hK) h1N.symm hH
  exact ⟨P', hsubW hP', fun i hi ↦ (hs i hi).mono fun k hk hkA ↦ (hk hkA).trans (ht hi)⟩

/-- If the bookkeeping takes all small values arbitrarily late and new functions are dominated by
old ones, then there is an uncountable `Q`-set in the last model. -/
theorem existsQSetIn_of_codes (hD : Setting M.carrier D.B D.A D.e ∅)
    (hdom : ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) K
      (hK : IsGeneric (csIterPoset M S hβ) K), ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
        ∃ g ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n)
    (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : UsesCodes D hb S)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  have C : Setting (M.extend _ hG).carrier D.B D.A D.e ∅ := ⟨hsub D.memB, hsub D.memA, hsub D.meme,
    empty_mem _, hD.code, h1.symm ▸ hD.tower.extend_of_dominated (hdom _ _ G hG)⟩
  refine C.existsQSetIn fun Z hZ _ ↦ ?_
  rw [h1]
  exact separates_of_codes D hb hD hdom hprop hcc hPs hst hbf hbs hG hZ

end Separation

/-! ### The stages with a code -/

/-- The stages at which the bookkeeping gives a set to be coded. -/
noncomputable def codes (M : CTM.{u}) (b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ y ∈ ran b, ZFSet.pair β y ∈ b ∧ ∅ ∈ y ∧ tag ∉ y) (aleph2In M.carrier)

include hb in
/-- The set of stages with a code belongs to the model. -/
theorem codes_mem : codes M b ∈ M.carrier := by
  have hr := ran_mem hb
  have h0 := empty_mem M.carrier
  have hm : tag ∈ M.carrier := singleton_mem h0
  exact sep_mem_of_definable (by zfdef) aleph2In_mem

/-- A stage is used for coding if the given set describes a set to be coded. -/
theorem mem_codes (hf : IsFunction b) {β c : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hc : ZFSet.pair β c ∈ b) : β ∈ codes M b ↔ ∅ ∈ c ∧ tag ∉ c := by
  refine (ZFSet.mem_sep.trans (and_iff_right hβ)).trans ⟨?_, fun h ↦
    ⟨c, mem_ran.mpr ⟨β, hc⟩, hc, h⟩⟩
  rintro ⟨y, -, hy, h⟩
  exact hf.2 _ _ _ hy hc ▸ h

/-- The coding forcing for an index set preserves lines. -/
theorem preservesLines_codePoset_index {N : CTM.{u}} {I B A e Y C Ω X : ZFSet.{u}}
    {hI : I ∈ N.carrier} {hB : B ∈ N.carrier} {hA : A ∈ N.carrier} {he : e ∈ N.carrier}
    {hY : Y ∈ N.carrier} (hi : IsIndex N.carrier I) (hX : ∀ θ N', ArithModel N.carrier θ N' →
      X ∈ N' → A ∈ N' ∧ e ∈ N' ∧ rndBinSeqs.{u} ∈ N') :
    PreservesLines N.carrier (codePoset N.carrier hI hB hA he hY) C Ω B X := by
  by_cases ht : IsCode e ∧ IsTower N.carrier I B A
  · obtain rfl := ht.2.eq_aleph1 hI hB hi
    exact preservesLines_codePoset hX
  · exact preservesLines_of_single (fun p hp ↦ (mem_codeP.mp hp).2.resolve_right fun h ↦ ht h.1)
      C Ω B X

/-- The coding forcing preserves lines, also in extensions of the model which contains the
tower. -/
theorem preservesLines_stagePoset {C Ω X : ZFSet.{u}} (hX : ∀ (W : Set ZFSet.{u})
      [TransitiveModel W], ∀ θ N, ArithModel W θ N → X ∈ N → D.A ∈ N ∧ D.e ∈ N ∧
        rndBinSeqs.{u} ∈ N) {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (h : ∅ ∈ entry b β)
    {P : ForcingPoset M.carrier} {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    PreservesLines (M.extend P hK).carrier (stagePoset M D P hK hb hβ) C Ω D.B X := by
  have h' := preservesLines_codePoset_index (N := M.extend P hK) (C := C) (Ω := Ω)
    (hI := subset_genericExtension P hK.one_mem aleph1In_mem)
    (hB := subset_genericExtension P hK.one_mem D.memB)
    (hA := subset_genericExtension P hK.one_mem D.memA)
    (he := subset_genericExtension P hK.one_mem D.meme)
    (hY := target_mem (subset_genericExtension P hK.one_mem aleph1In_mem)
      (subset_genericExtension P hK.one_mem (entry_mem hb hβ))
      (genericSet_mem_genericExtension P hK.toIsFilter)) (isIndex_extend M hK) (hX _)
  have h2 : stagePoset M D P hK hb hβ = codePoset (M.extend P hK).carrier _ _ _ _ _ :=
    mixPoset_code (W := (M.extend P hK).carrier) h
  exact h2 ▸ h'

/-- If the bookkeeping gives only sets to be coded, then all iterands preserve lines. -/
theorem supplies_codes_preservesLines {C Ω X : ZFSet.{u}} (hX : ∀ (W : Set ZFSet.{u})
      [TransitiveModel W], ∀ θ N, ArithModel W θ N → X ∈ N → D.A ∈ N ∧ D.e ∈ N ∧
        rndBinSeqs.{u} ∈ N) (h : ∀ β ∈ aleph2In M.carrier, ∅ ∈ entry b β) :
    Supplies (spec M D hb) fun N Q ↦ PreservesLines N.carrier Q C Ω D.B X := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  rw [eval_eq_stagePoset D hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK]
  exact preservesLines_stagePoset D hb hX _ (h β hβ) hK

/-! ### The mixed iteration -/

variable (T : CSIterSpec M (aleph2In M.carrier))

/-- The iteration which uses the coding forcing at the stages with a set to be coded, and the
iterands of `T` at the others. -/
@[expose] noncomputable def withCodes : CSIterSpec M (aleph2In M.carrier) :=
  mix (spec M D hb) T (codes_mem hb)

/-- A property of both kinds of iterands holds at all stages. -/
theorem withCodes_stage {T : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies (spec M D hb) Φ) (h' : Supplies T Φ)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withCodes D hb T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (withCodes D hb T) hγ).eval hK) := by
  by_cases hs : γ ∈ codes M b
  exacts [mix_of_mem _ h hγ hs hK, mix_of_notMem _ h' hγ hs hK]

/-- At a stage with a set to be coded the iterand is the coding forcing. -/
theorem withCodes_eval {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hs : β ∈ codes M b)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withCodes D hb T) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M (withCodes D hb T) hβ).eval hK =
      stagePoset M D _ hK hb (trans aleph2In_mem hβ) := by
  refine eval_eq_stagePoset D hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [withCodes, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [withCodes, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [withCodes, mix, ite_eq_left hs]; rfl)

/-- The mixed iteration uses the coding forcing for the given sets. -/
theorem usesCodes_withCodes (hf : IsFunction b) : UsesCodes D hb (withCodes D hb T) :=
  fun _ hβ _ hc h0 h1 _ hK ↦ withCodes_eval D hb T hβ ((mem_codes hf hβ hc).mpr ⟨h0, h1⟩) hK

/-- The iteration with codes and trees uses the trees at the tagged stages. -/
theorem usesTrees_withCodes {k : ZFSet.{u}} (hk : k ∈ M.carrier) (hf : IsFunction b) :
    UsesTrees hb hk (withCodes D hb (withTrees hb hk T)) := by
  intro β hβ c hc h0 K hK
  have hs : β ∉ codes M b := fun h ↦ ((mem_codes hf hβ hc).mp h).2 h0
  have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
  refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by
      simp only [withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by
      simp only [withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by
      simp only [withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)

variable {T}

/-- If the iterands of `T` preserve lines, then so do all iterands of the mixed iteration. -/
theorem withCodes_preservesLines {C Ω X : ZFSet.{u}} (hX : ∀ (W : Set ZFSet.{u})
      [TransitiveModel W], ∀ θ N, ArithModel W θ N → X ∈ N → D.A ∈ N ∧ D.e ∈ N ∧
        rndBinSeqs.{u} ∈ N) (hf : IsFunction b)
    (hT : Supplies T fun N Q ↦ PreservesLines N.carrier Q C Ω D.B X)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withCodes D hb T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    PreservesLines (M.extend _ hK).carrier ((csIterStageQ M (withCodes D hb T) hγ).eval hK)
      C Ω D.B X := by
  by_cases hs : γ ∈ codes M b
  · obtain ⟨y, -, hy, h0, -⟩ := (ZFSet.mem_sep.mp hs).2
    rw [withCodes_eval D hb T hγ hs hK]
    exact preservesLines_stagePoset D hb hX _ (entry_eq hf hy ▸ h0) hK
  · exact mix_of_notMem _ hT hγ hs hK

/-- All iterands of the mixed iteration satisfy the isomorphism condition. -/
theorem allPic_withCodes (hT : IsBackdrop T) : AllPic (withCodes D hb T) :=
  allPic_mix _ (supplies_task_isPicIn D hb) hT.pic

/-- The conditions of the mixed iteration are small. -/
theorem small_withCodes (hT : IsBackdrop T) (hCH : CHIn M.carrier) :
    (csIterPoset M (withCodes D hb T) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier := by
  refine small_conditions_of_stage _ ((allPic_withCodes D hb hT).aleph2CC hCH)
    (fun γ P hcc hs ↦ ?_) _ _
  by_cases h : γ ∈ codes M b
  · simp only [withCodes, mix, ite_eq_left h]
    exact mixData_small M D hcc hs
  · simp only [withCodes, mix, ite_eq_right h]
    exact hT.small γ P hcc hs

/-- **The last model of the mixed iteration.** Over a model of GCH there are an uncountable `Q`-set
and `𝔡 = ℵ₁`, `2^ℵ₁ = 𝔠 = ℵ₂`. -/
theorem withCodes_last_model (hT : IsBackdrop T) (hD : Setting M.carrier D.B D.A D.e ∅)
    (hGCH : GCHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (withCodes D hb T) (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      DominatingNumberEqAleph1In (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hAll := allPic_withCodes D hb hT
  have hprop := hAll.proper
  have hPs := small_withCodes D hb hT hCH
  have h1 := proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  have hbd := bounding_iteration hprop fun γ hγ K hK H hH ↦
    withCodes_stage D hb (supplies_task_givesBounding D hb) hT.bounding hγ hK H hH
  have hQ := existsQSetIn_of_codes D hb hD (fun β hβ K hK _ hf ↦ (hbd β hβ K hK).dominated hf)
    hprop (hAll.aleph2CC hCH) hPs (usesCodes_withCodes D hb T (isFunction_of_isFunc hbf)) hbf hbs hG
  have hp := ExistsQSetIn.powerAleph1EqContinuumIn hQ
  exact ⟨hQ, ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem (powerAleph1EqContinuumIn_implies_not_chIn hp), hAll.continuum_le hCH hG⟩, hp,
    (hbd _ _ G hG).dominatingNumberEqAleph1In (subset_genericExtension _ hG.one_mem) hCH h1⟩

end TopologyByExample.Forcing.PartitionQSet
