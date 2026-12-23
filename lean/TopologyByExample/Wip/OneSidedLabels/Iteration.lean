/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Iteration
public import TopologyByExample.Wip.OneSidedLabels.Described
public import TopologyByExample.Wip.OneSidedLabels.QSet
import all TopologyByExample.Forcing.BoundedQSet.Tasks

/-!
# The iteration of the posets of one-sided trees with another iterand

We iterate `ω₂` times with countable support. A bookkeeping function gives sets of indices, and the
posets of one-sided trees are used for them. At the other stages we use the iterands of an arbitrary
iteration. Suppose that all iterands satisfy the isomorphism condition and that the family of
functions avoids slaloms at all stages. Then there is an uncountable `Q`-set in the last model over
a model of GCH. Moreover `cov(ℳ) = ℵ₁ < non(ℳ)`, and `2^ℵ₁ = 𝔠 = ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedLabels

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open ProperPreservation
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {D : Params M.carrier} {v : ℕ → ℕ} {σ : ZFSet.{u}}
  (hσ : Width M.carrier v σ) (hv : ∀ j, (j + 1) * D.W j ≤ v j) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The iteration which uses the posets of one-sided trees at the stages with a task, and the
iterands of `T` at the others. -/
noncomputable def withCodes (T : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix ((described D hσ hv).spec hb) T (tasks_mem hb)

variable {T : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- A property of the posets of one-sided trees and of the other iterands holds at all stages. -/
theorem withCodes_stage {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {d g : ZFSet.{u}} (hd : d ∈ N.carrier)
      (hg : g ∈ N.carrier), Φ N (allLevels D v N.carrier hN hd hg)) (h' : Supplies T Φ)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withCodes hσ hv hb T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (withCodes hσ hv hb T) hγ).eval hK) := by
  by_cases hs : γ ∈ tasks M b
  exacts [mix_of_mem _ ((described D hσ hv).supplies_spec hb h) hγ hs hK,
    mix_of_notMem _ h' hγ hs hK]

/-- At a stage with a task the iterand is the poset of one-sided trees. -/
theorem eval_task (hf : IsFunction b) {β d : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hd : ZFSet.pair β d ∈ b) (h0 : d ≠ ∅) (h1 : tag ∉ d) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withCodes hσ hv hb T) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M (withCodes hσ hv hb T) hβ).eval hK =
      (described D hσ hv).stagePoset _ hK hb (trans aleph2In_mem hβ) := by
  have hs : β ∈ tasks M b := (mem_tasks hf hβ hd).mpr ⟨h0, h1⟩
  refine (described D hσ hv).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [withCodes, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [withCodes, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [withCodes, mix, ite_eq_left hs]; rfl)

variable (D v T) in
/-- The iterands satisfy the isomorphism condition, and the other iterands are small. -/
structure IsPartner : Prop where
  pic_trees : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {d g : ZFSet.{u}} (hd : d ∈ N.carrier)
    (hg : g ∈ N.carrier), IsPicIn N.carrier (allLevels D v N.carrier hN hd hg)
  pic : Supplies T fun N Q ↦ IsPicIn N.carrier Q
  small : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
    P.P ⊆ PartitionForcing.Small M.carrier →
      T.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier

/-- The family avoids slaloms at all stages of the iteration. -/
def AvoidsAlong (T : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) K
    (hK : IsGeneric (csIterPoset M (withCodes hσ hv hb T) hβ) K),
      CreatureQSet.Avoiding (M.extend _ hK).carrier v D.x

namespace IsPartner

variable (hT : IsPartner D v T)

include hT

/-- All iterands of the mixed iteration satisfy the isomorphism condition. -/
theorem allPic : AllPic (withCodes hσ hv hb T) :=
  allPic_mix _ ((described D hσ hv).supplies_spec hb hT.pic_trees) hT.pic

/-- The conditions of the mixed iteration are small. -/
theorem small_conditions (hCH : CHIn M.carrier) :
    (csIterPoset M (withCodes hσ hv hb T) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier := by
  refine small_conditions_of_stage _ ((hT.allPic hσ hv hb).aleph2CC hCH) (fun γ P hcc hs ↦ ?_) _ _
  by_cases h : γ ∈ tasks M b
  · simp only [withCodes, mix, ite_eq_left h]
    exact (described D hσ hv).names_small hcc hs (full_small D) (full_size D)
  · simp only [withCodes, mix, ite_eq_right h]
    exact hT.small γ P hcc hs

/-- If the bookkeeping takes all small values arbitrarily late, then each set of indices is coded in
the last model. -/
theorem codes (hav : AvoidsAlong hσ hv hb T) (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M (withCodes hσ hv hb T) (ZFSet.mem_insert _ _)) G)
    {Y : ZFSet.{u}} (hY : Y ∈ (M.extend _ hG).carrier) :
    ∃ Δ ∈ (M.extend _ hG).carrier, CodesAlong ZFSet.omega (aleph1In M.carrier) D.x Δ Y := by
  have hAll := hT.allPic hσ hv hb
  have hprop := hAll.proper
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hs0 : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem (empty_mem M.carrier)
  have hp0 := prod_mem h1 hs0
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hsm {i} (hi : i ∈ aleph1In M.carrier) : i ∈ PartitionForcing.Small M.carrier :=
    ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)
  have hX : ZFSet.prod (ZFSet.sep (· ∈ Y) (aleph1In M.carrier)) {∅} ∈ (M.extend _ hG).carrier :=
    prod_mem (sep_mem_of_definable (by zfdef) (hsub h1)) (hsub hs0)
  have hinj : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) {∅})
      (aleph1In M.carrier) := by
    refine hasInjectionIn_trans hp0 (prod_mem h1 h1) h1 (hasInjectionIn_of_subset hp0 ?_)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
    intro z hz
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mp hx ▸
      omega_subset_alephNatIn 1 ZFSet.omega_zero⟩
  obtain ⟨E, hE, ⟨-, hE1⟩, α, hα, hEY⟩ := exists_taskName (hAll.aleph2CC hCH)
    (hT.small_conditions hσ hv hb hCH) hG hp0 (fun z hz ↦ by
      obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
      exact small_pair (hsm hi) (ZFSet.mem_singleton.mp hx ▸ small_empty)) hinj hX
  have hEs : insert ∅ E ∈ PartitionForcing.Small M.carrier := small_insert small_empty hE
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs _ hEs α hα
  have hK := PartitionForcing.generic_upTo hG hβ
  let P := csIterPoset M (withCodes hσ hv hb T) (ZFSet.mem_insert_of_mem _ hβ)
  let K := PartitionForcing.upTo (S := withCodes hσ hv hb T) β G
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
    exact exists_congr fun p ↦ and_congr hgK (ZFSet.mem_insert_iff.trans (or_iff_right hpair))
  obtain ⟨H, hH, hsubW⟩ := PartitionForcing.exists_step hG hβ
  have hev := eval_task hσ hv hb (T := T) (isFunction_of_isFunc hbf) hβ hbβ
    (fun h ↦ ZFSet.notMem_empty _ (h ▸ ZFSet.mem_insert ∅ E))
    (fun h ↦ (ZFSet.mem_insert_iff.mp h).elim tag_ne_empty hE1) hK
  revert hH
  rw [hev]
  intro hH hsubW
  have hMN : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨Δ, hΔ, hs⟩ := Params.onePoset_codes (v := v) (M.extend P hK) hMN omega_mem
    (target_mem (hMN h1) (hMN (entry_mem hb (trans h2 hβ)))
      (genericSet_mem_genericExtension _ hK.toIsFilter))
    ⟨PartitionForcing.iter_aleph1 hprop _ hK, hv, hav _ _ _ hK⟩ unbounded_omega H hH
  exact ⟨Δ, hsubW hΔ, fun i hi ↦ (ht hi).symm.trans (hs i hi)⟩

/-- **The last model of the mixed iteration.** Suppose that the family avoids slaloms at all stages.
Over a model of GCH there is an uncountable `Q`-set, `cov(ℳ) = ℵ₁ < non(ℳ)`, and
`2^ℵ₁ = 𝔠 = ℵ₂`. -/
theorem last_model (hav : AvoidsAlong hσ hv hb T) (h1v : ∀ n, 1 ≤ v n) (hGCH : GCHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M (withCodes hσ hv hb T) (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      ¬MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hAll := hT.allPic hσ hv hb
  have hprop := hAll.proper
  have hn := hAll.not_meagreUniformity hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, hβb⟩ := hbs {∅} (small_insert small_empty small_empty) α hα
    refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
    rw [eval_task hσ hv hb (isFunction_of_isFunc hbf) hβ hβb tag_ne_empty
      (fun h ↦ tag_ne_empty (ZFSet.mem_singleton.mp h)) hK]
    have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact Params.onePoset_meagre (v := v) (M.extend _ hK) hMN omega_mem
      (target_mem (hMN aleph1In_mem) (hMN (entry_mem hb (trans aleph2In_mem hβ)))
        (genericSet_mem_genericExtension _ hK.toIsFilter))
      ⟨PartitionForcing.iter_aleph1 hprop _ hK, hv, hav _ _ _ hK⟩ ⟨fun _ h ↦ h, fun n hn ↦ by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        exact ⟨_, zfNat_mem_omega (n + 1), zfNat_mem_iff.mpr (Nat.lt_succ_self n)⟩⟩
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := PartitionForcing.iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  have hx := D.family.extend hsub h1
  have hc := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem fun h ↦ hn (exists_notMeagre h)
  refine ⟨hx.existsQSetIn_of_codesAlong fun Z hZ _ ↦
    h1.symm ▸ hT.codes hσ hv hb hav hCH hbf hbs hG hZ,
    (hav _ _ _ hG).meagreCoveringEqAleph1In h1v hx.mem fun l hl j ↦ ?_, hn,
    ⟨hc, hAll.continuum_le hCH hG⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
      aleph2In_mem (powersetIn_mem omega_mem) (powerset_aleph1_le hGCH hprop (hAll.aleph2CC hCH)
        (hT.small_conditions hσ hv hb hCH) hG) hc⟩
  obtain ⟨a, -, ha⟩ := hx.val l hl j
  exact ⟨a, (ha _).mpr rfl⟩

end IsPartner

end TopologyByExample.Forcing.OneSidedLabels
