/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.CreatureModel.Covering
public import TopologyByExample.Forcing.CreatureModel.Interface
public import TopologyByExample.Forcing.CreatureModel.LocalTests
public import TopologyByExample.Forcing.CreatureQSet.ClassIterate

/-!
# The iteration of splitting posets with another iterand

We iterate `ω₂` times with countable support. A bookkeeping function gives sets of indices, and the
splitting posets are used for them. At the other stages we use the iterands of an arbitrary
iteration which localizes functions. Then the family of functions avoids slaloms at all stages, and
the graphs form an uncountable `Q`-set in the last model. Moreover `cov(ℳ) = ℵ₁ < non(ℳ)`, and
`2^ℵ₁ = 𝔠 = ℵ₂`. If the other iterands preserve the sets of intervals which are closed under
shrinking, then `𝔰 = 𝔟 = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CreatureModel

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open ProperPreservation
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} (F : SplittingPoset M) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

namespace SplittingPoset

/-- The iteration which uses the splitting posets at the stages with a task, and the iterands of `T`
at the others. -/
noncomputable def withSplitting (T : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix (F.E.spec hb) T (tasks_mem hb)

/-- With the iteration `T` at the stages without a task, the family avoids slaloms at all stages. -/
structure IsLocalizing (T : CSIterSpec M (aleph2In M.carrier)) : Prop where
  pic : Supplies T fun N Q ↦ IsPicIn N.carrier Q
  localizes : Supplies T fun N Q ↦ ∀ H (hH : IsGeneric Q H),
    LocalizesIn F.𝒲 F.𝓑 N.carrier (N.extend Q hH).carrier
  small : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
    P.P ⊆ PartitionForcing.Small M.carrier →
      T.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier

/-- The iterands of `T` can be used at the stages without a task, and they preserve the sets of
intervals which are closed under shrinking. -/
structure IsPartner (T : CSIterSpec M (aleph2In M.carrier)) : Prop extends IsLocalizing F T where
  rows : ∀ p ∈ M.carrier, IsTripleCode p → Supplies T fun N Q ↦
    RowPreservingOn N.carrier Q (intervalRows p) (shrinking p)

variable {T : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- A property of both kinds of iterands holds at all stages. -/
theorem withSplitting_stage {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies (F.E.spec hb) Φ) (h' : Supplies T Φ)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (F.withSplitting hb T) hγ).eval hK) := by
  by_cases hs : γ ∈ tasks M b
  exacts [mix_of_mem _ h hγ hs hK, mix_of_notMem _ h' hγ hs hK]

/-- At a stage with a task the iterand is the splitting poset. -/
theorem eval_task (hf : IsFunction b) {β d : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hd : ZFSet.pair β d ∈ b) (h0 : d ≠ ∅) (h1 : tag ∉ d) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M (F.withSplitting hb T) hβ).eval hK =
      F.E.stagePoset _ hK hb (trans aleph2In_mem hβ) := by
  have hs : β ∈ tasks M b := (mem_tasks hf hβ hd).mpr ⟨h0, h1⟩
  refine F.E.eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [withSplitting, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [withSplitting, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [withSplitting, mix, ite_eq_left hs]; rfl)

namespace IsLocalizing

variable {F} (hT : F.IsLocalizing T)

include hT

/-- All iterands of the mixed iteration satisfy the isomorphism condition. -/
theorem allPic : AllPic (F.withSplitting hb T) :=
  allPic_mix _ (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.isPicIn N hN hd hg) hT.pic

/-- The conditions of the mixed iteration are small. -/
theorem small_conditions (hCH : CHIn M.carrier) :
    (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier := by
  refine small_conditions_of_stage _ ((hT.allPic hb).aleph2CC hCH) (fun γ P hcc hs ↦ ?_) _ _
  by_cases h : γ ∈ tasks M b
  · simp only [withSplitting, mix, ite_eq_left h]
    exact F.E.names_small hcc hs F.small F.size
  · simp only [withSplitting, mix, ite_eq_right h]
    exact hT.small γ P hcc hs

/-- The family avoids slaloms at all stages of the iteration. -/
theorem avoiding {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) hβ) G) :
    CreatureQSet.Avoiding (M.extend _ hG).carrier F.s' F.x := by
  have hprop := (hT.allPic hb).proper
  refine F.avoiding_extend (subset_genericExtension _ hG.one_mem)
    (ProperIteration.iter_aleph1 hprop hβ hG)
    (localizesIn_iteration F.bound_width F.bound_pow ⟨_, F.bound_P⟩ hprop (fun γ hγ K hK H hH ↦
      F.withSplitting_stage hb (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.localizes N hN hd hg)
        hT.localizes hγ hK H hH)
      (ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)) hβ hG)

/-- If the bookkeeping takes all small values arbitrarily late, then the graphs of the functions are
split for each set of indices in the last model. -/
theorem splits (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G)
    {Y : ZFSet.{u}} (hY : Y ∈ (M.extend _ hG).carrier) :
    ∃ D ∈ (M.extend _ hG).carrier, Splits (aleph1In M.carrier) F.x D Y := by
  have hAll := hT.allPic hb
  have hprop := hAll.proper
  obtain ⟨c, hc, h0, hc1, α, hα, hcY⟩ := exists_targetCode (hAll.aleph2CC hCH)
    (hT.small_conditions hb hCH) hG hY
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs c hc α hα
  obtain rfl := entry_eq (isFunction_of_isFunc hbf) hbβ
  have hK := ProperIteration.generic_upTo hG hβ
  obtain ⟨H, hH, hsubW⟩ := ProperIteration.exists_step hG hβ
  have hev := F.eval_task hb (T := T) (isFunction_of_isFunc hbf) hβ hbβ
    (fun h ↦ ZFSet.notMem_empty _ (h ▸ h0)) hc1 hK
  revert hH
  rw [hev]
  intro hH hsubW
  obtain ⟨D, hD, hs⟩ := F.splits (M.extend _ hK) _ _ _ (ProperIteration.iter_aleph1 hprop _ hK)
    (hT.avoiding hb _ hK) H hH
  exact ⟨D, hsubW hD, fun i hi ↦ (hs i hi).mono fun j h a ha ↦
    (h a ha).trans (hcY β hβ hαβ i hi)⟩

/-- If CH fails in the last model of the mixed iteration over a model of GCH, then this model has an
uncountable `Q`-set, `cov(ℳ) = ℵ₁` and `2^ℵ₁ = 𝔠 = ℵ₂`. -/
theorem last_model_of_not_ch (hGCH : GCHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G)
    (h : ¬CHIn (M.extend _ hG).carrier) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hAll := hT.allPic hb
  have hprop := hAll.proper
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := ProperIteration.iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  have hx := F.family.extend hsub h1
  have hc := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem h
  refine ⟨hx.existsQSetIn fun Z hZ _ ↦ h1.symm ▸ hT.splits hb hCH hbf hbs hG hZ,
    (hT.avoiding hb _ hG).meagreCoveringEqAleph1In F.one_le_s' hx.mem fun l hl j ↦ ?_,
    ⟨hc, hAll.continuum_le hCH hG⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
      aleph2In_mem (powersetIn_mem omega_mem) (powerset_aleph1_le hGCH hprop (hAll.aleph2CC hCH)
        (hT.small_conditions hb hCH) hG) hc⟩
  obtain ⟨a, -, ha⟩ := hx.val l hl j
  exact ⟨a, (ha _).mpr rfl⟩

end IsLocalizing

namespace IsPartner

variable {F} (hT : F.IsPartner T)

include hT

/-- **The last model of the mixed iteration.** Over a model of GCH there is an uncountable `Q`-set,
`𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < non(ℳ)` and `2^ℵ₁ = 𝔠 = ℵ₂`. -/
theorem last_model (hGCH : GCHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      ¬MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
      BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hAll := hT.allPic hb
  have hprop := hAll.proper
  have hf := isFunction_of_isFunc hbf
  have hn := hAll.not_meagreUniformity hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, hβb⟩ := hbs {∅} (small_insert small_empty small_empty) α hα
    refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
    rw [F.eval_task hb hf hβ hβb tag_ne_empty
      (fun h ↦ tag_ne_empty (ZFSet.mem_singleton.mp h)) hK]
    exact F.meagre (M.extend _ hK) _ _ _ (ProperIteration.iter_aleph1 hprop _ hK)
      (hT.avoiding hb _ hK)
  obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
  obtain ⟨hbd, hsp⟩ := csIter_bounding_splitting hCH hprop isLimitOrdinal_aleph2In.2.2 hpM hp
    (fun γ hγ K hK ↦ F.withSplitting_stage hb (Φ := fun N Q ↦ p ∈ N.carrier →
        RowPreservingOn N.carrier Q (intervalRows p) (shrinking p))
      (F.E.supplies_spec hb fun N hN _ _ hd hg hpN ↦
        rowPreservingOn_intervals (F.isPicIn N hN hd hg).proper (F.bounding N hN hd hg) hpN hp)
      ((hT.rows p hpM hp).mono fun _ _ h _ ↦ h) hγ hK
      (subset_genericExtension _ hK.one_mem hpM)) (ZFSet.mem_insert _ _) hG
  obtain ⟨hQ, hcov, hc, hp⟩ := hT.last_model_of_not_ch hb hGCH hbf hbs hG
    fun h ↦ hn (exists_notMeagre h)
  exact ⟨hQ, hcov, hn, hbd, hsp, hc, hp⟩

end IsPartner

end SplittingPoset

end TopologyByExample.Forcing.CreatureModel
