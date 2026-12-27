/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.BoundedQSet.Tree
public import TopologyByExample.Forcing.ProperIteration.SameStage
public import TopologyByExample.Forcing.ProperIteration.Souslin
import TopologyByExample.Forcing.BoundedQSet.Tasks

/-!
# Destroying Souslin trees one at a time

Consider a countable support iteration of length `ω₂` with small conditions. A Souslin tree of the
last model is coded by a relation on `ω₁` with a small name, and it is a Souslin tree in the models
of all late stages. If the bookkeeping function gives this name at a late stage, then the iterand at
this stage is the tree, which has an uncountable branch in all later models. So there are no Souslin
trees in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing PartitionForcing.Different
open ProperIteration (AllPic upTo generic_upTo exists_step iter_aleph1)

variable {M : CTM.{u}} {b k : ZFSet.{u}} (hb : b ∈ M.carrier) (hk : k ∈ M.carrier)

/-- The elements of `ω₁ × 2` are coded by countable ordinals. -/
theorem exists_digitCode (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ k ∈ M, IsInjection (digits M) (aleph1In M) k := by
  have h1 := aleph1In_mem (M := M)
  have hsub : ZFSet.omega ⊆ aleph1In M := omega_subset_alephNatIn 1
  exact hasInjectionIn_trans digits_mem (prod_mem h1 h1) h1
    (hasInjectionIn_of_subset digits_mem fun z hz ↦ by
      obtain ⟨a, ha, i, hi, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr
        ⟨ha, hsub (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hi)⟩)
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)

/-- The iteration uses the decoded tree at all stages where the bookkeeping gives a set with the
element `{∅}`. -/
def UsesTrees (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ β (hβ : β ∈ aleph2In M.carrier), ∀ c, ZFSet.pair β c ∈ b → tag ∈ c → ∀ K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
      (csIterStageQ M S hβ).eval hK =
        (treeData M hk).stagePoset _ hK hb (trans aleph2In_mem hβ)

variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- If the bookkeeping takes all small values arbitrarily late, then there are no Souslin trees in
the last model. -/
theorem not_existsBinarySouslinTreeIn_of_trees (hkf : IsInjection (digits M.carrier)
      (aleph1In M.carrier) k) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : UsesTrees hb hk S)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  rintro ⟨T, hTW, hT⟩
  let W := (M.extend _ hG).carrier
  let w := aleph1In M.carrier
  have hw : w ∈ M.carrier := aleph1In_mem
  have h2 := aleph2In_mem (M := M.carrier)
  have h0 := empty_mem M.carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have h1W : aleph1In W = w := iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have hsm {i} (hi : i ∈ w) : i ∈ PartitionForcing.Small M.carrier :=
    ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)
  -- code the tree by a relation on `ω₁`
  obtain ⟨he, hTi⟩ := souslinTree_empty_and_inj hTW hT
  obtain ⟨π, hπ, hπf, hπs⟩ := hasSurjectionIn_of_hasInjectionIn hTW aleph1In_mem he hTi
  rw [h1W] at hπf hπs
  have hπi := isFunction_of_isFunc hπf
  have hTd {t : ZFSet.{u}} (ht : t ∈ T) : t ⊆ digits M.carrier := fun z hz ↦ by
    obtain ⟨α, hα, htf⟩ := hT.1 t ht
    obtain ⟨a, ha, i, hi, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ (h1W ▸ hα : α ∈ w) ha, hi⟩
  let X := ZFSet.pairSep (fun ξ η ↦ ∃ t ∈ T, ZFSet.pair ξ t ∈ π ∧ ∃ z ∈ t, ZFSet.pair z η ∈ k) w w
  have hkW := hsub hk
  have hX : X ∈ W := pairSep_mem (by zfdef) (hsub hw) (hsub hw)
  have hrow {ξ t z η : ZFSet.{u}} (ht : ZFSet.pair ξ t ∈ π) (hz : z ∈ digits M.carrier)
      (hη : ZFSet.pair z η ∈ k) : ZFSet.pair ξ η ∈ X ↔ z ∈ t := by
    obtain ⟨hξ, htT⟩ := ZFSet.pair_mem_prod.mp (hπf.1 ht)
    have hηw := (ZFSet.pair_mem_prod.mp (hkf.1.1 hη)).2
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, t', -, ht', z', hz', hη'⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain rfl := hπi.2 _ _ _ ht ht'
      exact hkf.2 z hz z' (hTd htT hz') _ hηw hη hη' ▸ hz'
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, hξ, _, hηw, rfl, t, htT, ht, z, h, hη⟩
  -- take a late stage at which the bookkeeping gives a name for the relation
  obtain ⟨α, hα, hαT⟩ := hAll.exists_stage_souslinTree hCH hG hTW hT
  obtain ⟨E, hE, -, α', hα', hEX⟩ := exists_taskName (hAll.aleph2CC hCH) hPs hG (prod_mem hw hw)
    (fun z hz ↦ by
      obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hz
      exact small_pair (hsm hi) (hsm hj))
    (hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In (omega_subset_alephNatIn 1)) hX
  obtain ⟨δ, hδ, hαδ, hαδ'⟩ : ∃ δ ∈ aleph2In M.carrier, α ⊆ δ ∧ α' ⊆ δ := by
    have ho := isOrdinal_aleph2In (M := M.carrier)
    rcases (ho.mem hα).mem_trichotomous (ho.mem hα') with h | rfl | h
    · exact ⟨α', hα', (ho.mem hα').isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, (ho.mem hα).isTransitive _ h⟩
  have hEs : insert tag E ∈ PartitionForcing.Small M.carrier := small_insert
    (small_insert small_empty small_empty) hE
  obtain ⟨β, hβ, hδβ, hbβ⟩ := hbs _ hEs δ hδ
  obtain ⟨hTN, hTS⟩ := hαT β hβ fun _ h ↦ hδβ (hαδ h)
  have hK := generic_upTo hG hβ
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)
  let K := upTo (S := S) β G
  let N := (M.extend P hK).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have h1N : aleph1In N = w := iter_aleph1 hAll.proper _ hK
  have hen : entry b β = insert tag E := entry_eq (isFunction_of_isFunc hbf) hbβ
  have hcode {ξ η : ZFSet.{u}} (hξ : ξ ∈ w) (hη : η ∈ w) :
      (∃ p ∈ genericSet P K, ZFSet.pair p (ZFSet.pair ξ η) ∈ entry b β) ↔ ZFSet.pair ξ η ∈ X := by
    rw [hEX β hβ (fun _ h ↦ hδβ (hαδ' h)) _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩), hen]
    refine exists_congr fun p ↦ and_congr (mem_genericSet hK.subset) ?_
    refine ZFSet.mem_insert_iff.trans (or_iff_right fun h ↦ ?_)
    have hp : ({p} : ZFSet.{u}) ∈ ZFSet.pair p (ZFSet.pair ξ η) := ZFSet.mem_pair.mpr (.inl rfl)
    exact ZFSet.notMem_empty p (ZFSet.mem_singleton.mp (h ▸ hp : {p} ∈ tag) ▸
      ZFSet.mem_singleton.mpr rfl)
  -- the decoded tree is the given one
  have hrow' {ξ t z : ZFSet.{u}} (ht : ZFSet.pair ξ t ∈ π) (hz : z ∈ digits M.carrier) :
      z ∈ t ↔ ∃ η ∈ w, ZFSet.pair z η ∈ k ∧
        ∃ p ∈ genericSet P K, ZFSet.pair p (ZFSet.pair ξ η) ∈ entry b β := by
    have hξ := (ZFSet.pair_mem_prod.mp (hπf.1 ht)).1
    constructor
    · intro h
      obtain ⟨η, hη, -⟩ := hkf.1.2 z hz
      have hηw := (ZFSet.pair_mem_prod.mp (hkf.1.1 hη)).2
      exact ⟨η, hηw, hη, (hcode hξ hηw).mpr ((hrow ht hz hη).mpr h)⟩
    · rintro ⟨η, hηw, hη, h⟩
      exact (hrow ht hz hη).mp ((hcode hξ hηw).mp h)
  have hdec : treeOf N (digits M.carrier) w k (entry b β) (genericSet P K) = T := by
    ext t
    rw [treeOf, ZFSet.mem_sep, mem_powersetIn (hMN digits_mem)]
    constructor
    · rintro ⟨⟨-, htd⟩, ξ, hξ, h⟩
      obtain ⟨t', ht', -⟩ := hπf.2 ξ hξ
      have ht'T := (ZFSet.pair_mem_prod.mp (hπf.1 ht')).2
      have : t = t' := ZFSet.ext fun z ↦
        ⟨fun hz ↦ (hrow' ht' (htd hz)).mpr ((h z (htd hz)).mp hz),
          fun hz ↦ (h z (hTd ht'T hz)).mpr ((hrow' ht' (hTd ht'T hz)).mp hz)⟩
      exact this ▸ ht'T
    · intro ht
      obtain ⟨ξ, hξ, hξt⟩ := hπs t ht
      exact ⟨⟨trans (M := N) hTN ht, hTd ht⟩, ξ, hξ, fun z hz ↦ hrow' hξt hz⟩
  have htask : IsTask N w (treeOf N (digits M.carrier) w k (entry b β) (genericSet P K)) :=
    ⟨h1N.symm, hdec.symm ▸ hTS⟩
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  have hev := (hst β hβ _ hbβ (ZFSet.mem_insert _ _) K hK).trans (treeStage_tree
    (hX := hMN digits_mem) (hw := hMN hw) (hk := hMN hk) (hc := hMN (entry_mem hb (trans h2 hβ)))
    (hg := genericSet_mem_genericExtension _ hK.toIsFilter) htask)
  revert hH
  rw [hev]
  intro hH hsubW
  refine not_souslinTree_of_generic (M.extend P hK) _ htask.2 hH hsubW (h1W.trans h1N.symm) ?_
  exact hdec.symm ▸ hT

/-! ### Trees as iterands at the remaining stages -/

/-- The stages at which the bookkeeping gives a set with the element `{∅}`. -/
noncomputable def tagged (M : CTM.{u}) (b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ y ∈ ran b, ZFSet.pair β y ∈ b ∧ tag ∈ y) (aleph2In M.carrier)

include hb in
/-- The set of tagged stages belongs to the model. -/
theorem tagged_mem : tagged M b ∈ M.carrier := by
  have hr := ran_mem hb
  have hm : tag ∈ M.carrier := singleton_mem (empty_mem M.carrier)
  exact sep_mem_of_definable (by zfdef) aleph2In_mem

/-- A stage is tagged if the given set has the element `{∅}`. -/
theorem mem_tagged (hf : IsFunction b) {β c : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hc : ZFSet.pair β c ∈ b) : β ∈ tagged M b ↔ tag ∈ c := by
  refine (ZFSet.mem_sep.trans (and_iff_right hβ)).trans ⟨?_, fun h ↦
    ⟨c, mem_ran.mpr ⟨β, hc⟩, hc, h⟩⟩
  rintro ⟨y, -, hy, h⟩
  exact hf.2 _ _ _ hy hc ▸ h

/-- The iteration which uses the decoded trees at the tagged stages, and the iterands of `R` at the
others. -/
noncomputable def withTrees (R : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  ProperIteration.mix (treeSpec M hk hb) R (tagged_mem hb)

/-- A property of the trees and of the iterands of `R` is supplied by the mixed iteration. -/
theorem supplies_withTrees {R : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ProperIteration.Supplies (treeSpec M hk hb) Φ) (h' : ProperIteration.Supplies R Φ) :
    ProperIteration.Supplies (withTrees hb hk R) Φ := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  by_cases hs : β ∈ tagged M b
  · simp only [withTrees, ProperIteration.mix, ite_eq_left hs] at h₁ h₂ h₃
    exact h β hβ P ho Q h₁ h₂ h₃ K hK
  · simp only [withTrees, ProperIteration.mix, ite_eq_right hs] at h₁ h₂ h₃
    exact h' β hβ P ho Q h₁ h₂ h₃ K hK

/-- The trees together with another iteration can be used at the stages without a task. -/
theorem IsBackdrop.withTrees {R : CSIterSpec M (aleph2In M.carrier)} (hR : IsBackdrop R) :
    IsBackdrop (withTrees hb hk R) where
  pic := supplies_withTrees hb hk (supplies_tree_isPicIn M hk hb) hR.pic
  bounding := supplies_withTrees hb hk (supplies_tree_givesBounding M hk hb) hR.bounding
  small γ P hcc hs := by
    by_cases h : γ ∈ tagged M b
    · simp only [BoundedQSet.withTrees, ProperIteration.mix, ite_eq_left h]
      exact treeSpec_small M hk hb γ P hcc hs
    · simp only [BoundedQSet.withTrees, ProperIteration.mix, ite_eq_right h]
      exact hR.small γ P hcc hs

/-- An iteration uses the decoded trees if it agrees with the iteration of these trees at the stages
where the bookkeeping gives a set with the element `{∅}`. -/
theorem usesTrees_of_sameStage {S : CSIterSpec M (aleph2In M.carrier)}
    (h : ∀ β ∈ aleph2In M.carrier, ∀ c, ZFSet.pair β c ∈ b → tag ∈ c →
      SameStage S (treeSpec M hk hb) β) : UsesTrees hb hk S := by
  intro β hβ c hc h0 K hK
  have h := h β hβ c hc h0
  exact (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _
    ((csIterStageQ_QP _ hβ).trans (congrFun₂ h.qp _ _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun₂ h.qle _ _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun₂ h.qone _ _)) hK

/-- An iteration with any iterands at the stages with a task, and with trees, uses the trees at the
tagged stages. -/
theorem usesTrees_mix {A R : CSIterSpec M (aleph2In M.carrier)} (hf : IsFunction b) :
    UsesTrees hb hk (ProperIteration.mix A (withTrees hb hk R) (tasks_mem hb)) :=
  usesTrees_of_sameStage hb hk fun _ hβ _ hc h0 ↦
    (SameStage.mix_right _ fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0).trans
      (.mix_left _ ((mem_tagged hf hβ hc).mpr h0))

/-- There are no Souslin trees in the last model of the iteration with tasks and trees. -/
theorem IsBackdrop.no_souslinTree (D : Ground M.carrier)
    {R : CSIterSpec M (aleph2In M.carrier)} (hR : IsBackdrop R)
    (hkf : IsInjection (digits M.carrier) (aleph1In M.carrier) k) (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (withTasks D hb (BoundedQSet.withTrees hb hk R))
      (ZFSet.mem_insert _ _)) G) : ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  not_existsBinarySouslinTreeIn_of_trees hb hk hkf ((hR.withTrees hb hk).allPic D hb) hCH
    ((hR.withTrees hb hk).small_withTasks D hb hCH)
    (usesTrees_mix hb hk (isFunction_of_isFunc hbf)) hbf hbs hG

end TopologyByExample.Forcing.BoundedQSet

/-! ### Stages with the empty set as value -/

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet
open PartitionForcing hiding stagePoset

variable {M : CTM.{u}} {b k β : ZFSet.{u}} {A R : CSIterSpec M (aleph2In M.carrier)}

/-- The bookkeeping `b` gives every small set at arbitrarily late stages. -/
def IsBookkeeping (M : CTM.{u}) (b : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b ∧
    ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b

/-- The iteration `S` uses the iterands of `R` at the stages with the empty set as value. -/
def UsesAtEmpty (b : ZFSet.{u}) (S R : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage S R β

/-- At a stage with the empty set as its value there is no task. -/
theorem sameStage_tasks (hb : b ∈ M.carrier) (hB : IsBookkeeping M b)
    (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :
    SameStage (mix A R (tasks_mem hb)) R β :=
  .mix_right _ fun hs ↦ ((mem_tasks (isFunction_of_isFunc hB.1) hβ h).mp hs).1 rfl

/-- At a stage with the empty set as its value the trees are not used. -/
theorem sameStage_withTrees (hb : b ∈ M.carrier) (hk : k ∈ M.carrier) (hB : IsBookkeeping M b)
    (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :
    SameStage (withTrees hb hk R) R β :=
  .mix_right _ fun hs ↦
    ZFSet.notMem_empty _ ((mem_tagged (isFunction_of_isFunc hB.1) hβ h).mp hs)

end TopologyByExample.Forcing
