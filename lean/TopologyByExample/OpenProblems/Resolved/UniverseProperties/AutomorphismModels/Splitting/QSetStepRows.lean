/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.PartitionQSet.Partition
public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UnseparatedSteps.Internal
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsPrinciple
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.SplitSilver
public import TopologyByExample.Forcing.UnseparatedSteps.Fillers
public import TopologyByExample.Forcing.GradedFull.SmallSpec
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.OneSidedCodes
public import TopologyByExample.Forcing.SplittingTrees.FreeSequences
public import TopologyByExample.Forcing.SplittingTrees.GuessBeside
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BoundedQSet.Avoid
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.HittingRows.AvoidIteration
import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.MillerModels.IterationGrouping
import TopologyByExample.Forcing.PartitionForcing.Rows
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.ReachingStages
import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.UnseparatedSteps.Iterate
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.OneSidedCoding.WideRows
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.TreeCover
import TopologyByExample.Forcing.SplittingTrees.Lines
import TopologyByExample.Forcing.TrivialGluing.SilverLines

/-!
# Trivial automorphisms, `Q`-sets, free sequences and steps of towers in one model

Over a model of the axiom of constructibility we iterate the forcings with one-sided codes. At the
limit stages in two disjoint reaching sets we use forcing with splitting trees and Silver forcing.
The other limit stages and their successors add free sequences for guessed relations. At the
remaining free stages we use wide trees, if `non(ℳ)` is to be large, and the small poset which
destroys Souslin trees. If a Souslin tree is to be kept, then we omit the free sequences and the
small poset.

* `exists_qSet_automorphismsInduced_steps`: models of `𝔡 = ℵ₁` and `𝔠 = 2^ℵ₁ = ℵ₂` with an
  uncountable `Q`-set, in which all automorphisms of the subsets of `ω` modulo finite sets are
  induced by relations with finite rows and every increasing `ω₁`-tower has two classes of steps
  which no set separates, with arbitrary answers to the questions whether `non(ℳ) > ℵ₁`, whether
  Cantor space has a partition into `ℵ₁` closed sets, and whether there are Souslin trees. In the
  models without Souslin trees every splitting relation of being far has a free sequence of length
  `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.PartitionForcing.Different
open Forcing.BoundedQSet Forcing.TrivialInPowerRows Forcing.MillerReflect Forcing.Silver
open Forcing.OneSidedCoding Forcing.PartitionTight Forcing.PPointLimit TrivialGluing
open Forcing.RowHitting (RowPreserving RowPreservingFor)
open Forcing.PartitionForcing (finite_mem)
open Forcing.PartitionForcing.SmallTrees (smallTreeSpec)
open Forcing.PartitionPromise (isFiniteIn_of_finite)
open Forcing.FarRelationRows (limits limits_mem nexts)
open Forcing.FarQSetRows (guessStages twoIterands emptyStages emptyStages_mem IsClearBook IsFiller
  UsesFreeOn pairRows)

/-- The finite subsets of a set of a model are the same in all larger models. -/
private theorem finSubsets_eq {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (h : V ⊆ W) {A : ZFSet.{u}} (hA : A ∈ V) : b3FinSubsetsIn W A = b3FinSubsetsIn V A := by
  ext F
  rw [mem_b3FinSubsetsIn hA, mem_b3FinSubsetsIn (h hA)]
  constructor
  · rintro ⟨-, hFA, hF⟩
    have hfin : {x | x ∈ F}.Finite := hF.finite
    obtain ⟨F', hF', he⟩ := finite_mem hfin fun x hx ↦ TransitiveModel.trans hA (hFA hx)
    obtain rfl : F' = F := ZFSet.ext he
    exact ⟨hF', hFA, isFiniteIn_of_finite hF' hfin⟩
  · rintro ⟨hFV, hFA, hF⟩
    exact ⟨h hFV, hFA, isFiniteIn_of_finite (h hFV) hF.finite⟩

/-- The number codes of pairs form a relation whose rows have two elements. -/
private theorem rowsOfTwo_pairRows {p : ZFSet.{u}} (hp : FarQSetRows.IsCoding p) :
    RowsOfTwo (pairRows p) := by
  intro m hm
  have h0 : (∅ : ZFSet.{u}) ∈ zfNat 2 := zfNat_mem_iff (m := 0).mpr (by omega)
  have h1 : zfNat.{u} 1 ∈ zfNat 2 := zfNat_mem_iff.mpr (by omega)
  obtain ⟨i, hi, hpi⟩ := hp.exists_code hm h0
  obtain ⟨j, hj, hpj⟩ := hp.exists_code hm h1
  refine ⟨i, hi, j, hj, Forcing.Filling.pair_mem_pairSep.mpr ⟨hm, hi, _, h0, hpi⟩,
    Forcing.Filling.pair_mem_pairSep.mpr ⟨hm, hj, _, h1, hpj⟩, fun l hl h ↦ ?_⟩
  obtain ⟨-, -, c, hc, hpl⟩ := Forcing.Filling.pair_mem_pairSep.mp h
  have hf := isFunction_of_isFunc hp.1
  rcases mem_zfNat_two_iff.mp hc with rfl | rfl
  exacts [.inl (hf.2 _ _ _ hpl hpi), .inr (hf.2 _ _ _ hpl hpj)]

/-- The rows given by two injections with disjoint ranges have two elements. -/
private theorem rowsOfTwo_digits {c₀ c₁ : ZFSet.{u}} (h : Digits c₀ c₁) : RowsOfTwo (c₀ ∪ c₁) := by
  intro m hm
  obtain ⟨i, hi, hiu⟩ := h.zero.1.2 m hm
  obtain ⟨j, hj, hju⟩ := h.one.1.2 m hm
  exact ⟨i, (ZFSet.pair_mem_prod.mp (h.zero.1.1 hi)).2, j,
    (ZFSet.pair_mem_prod.mp (h.one.1.1 hj)).2, ZFSet.mem_union.mpr (.inl hi),
    ZFSet.mem_union.mpr (.inr hj), fun l _ hl ↦ (ZFSet.mem_union.mp hl).imp (hiu l) (hju l)⟩

variable {M : CTM.{u}}

/-- The iterands can be used beside the forcings with one-sided codes. -/
private structure IsGood (n : Bool) (C B X : ZFSet.{u}) (R : CSIterSpec M (aleph2In M.carrier)) :
    Prop where
  backdrop : IsBackdrop R
  lines : Supplies R fun N Q ↦ PreservesLines N.carrier Q C (Index M.carrier) B X
  two : ∀ e, RowsOfTwo e → Supplies R fun N Q ↦ RowPreservingFor N.carrier Q e
  rows : n = false → Supplies R fun N Q ↦ RowPreserving N.carrier Q

private theorem IsGood.mix {n : Bool} {C B X s : ZFSet.{u}}
    {R R' : CSIterSpec M (aleph2In M.carrier)} (h : IsGood n C B X R) (h' : IsGood n C B X R')
    (hs : s ∈ M.carrier) : IsGood n C B X (ProperIteration.mix R R' hs) :=
  ⟨FarQSetRows.isBackdrop_mix hs h.backdrop h'.backdrop,
    Forcing.CreatureTower.supplies_mix hs h.lines h'.lines,
    fun e he ↦ Forcing.CreatureTower.supplies_mix hs (h.two e he) (h'.two e he),
    fun hn ↦ Forcing.CreatureTower.supplies_mix hs (h.rows hn) (h'.rows hn)⟩

private theorem isGood_filler {n : Bool} {C B X : ZFSet.{u}}
    {R : CSIterSpec M (aleph2In M.carrier)} (h : IsFiller R) : IsGood n C B X R :=
  have hr := h.total.mono fun _ _ ↦ Forcing.RowHitting.TotallyProper.rowPreserving
  ⟨h.isBackdrop, h.preservesLines _ _ _ _, fun e _ ↦ hr.mono fun _ _ h ↦ h e, fun _ ↦ hr⟩

private theorem isFiller_smallTree : IsFiller (smallTreeSpec M) :=
  ⟨(PartitionForcing.SmallTrees.isBackdrop_smallTree M).pic,
    PartitionForcing.SmallTrees.supplies_smallTree_totallyProper M,
    PartitionForcing.SmallTrees.smallTree_small M⟩

/-- There are a tower and a family of closed sets whose lines are preserved by splitting trees,
Silver forcing and wide trees. -/
private theorem exists_lines_good (hCH : CHIn M.carrier) :
    ∃ C B A e X : ZFSet.{u}, PartitionQSet.Lines M.carrier C B A e X ∧
      (∀ n, IsGood n C B X (niceSplit M)) ∧ (∀ n, IsGood n C B X (niceSilver M)) ∧
        IsGood true C B X (wideSpec M aleph2In_mem isOrdinal_aleph2In) := by
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (pair_mem (pair_mem (b3FinSubsetsIn_mem
    (cells_mem (V := M.carrier))) (lineParams_mem (V := M.carrier))) (nodeCode_mem M))
  have hp (W : Set ZFSet.{u}) [TransitiveModel W] {θ N : ZFSet.{u}} (hm : ArithModel W θ N)
      (hN : X ∈ N) := elemSubmodel_pair_proj_mem hm.model.mem hm.model.regular hm.model.elem.2.2
        (hX W θ N hm hN)
  have hq (W : Set ZFSet.{u}) [TransitiveModel W] {θ N : ZFSet.{u}} (hm : ArithModel W θ N)
      (hN : X ∈ N) := elemSubmodel_pair_proj_mem hm.model.mem hm.model.regular hm.model.elem.2.2
        (hp W hm hN).1
  have hr1 : Supplies (niceSplit M) fun N Q ↦ RowPreserving N.carrier Q :=
    supplies_niceSplit.mono fun _ _ ⟨h, he⟩ ↦ he ▸ rowPreserving_split h
  have hr2 : Supplies (niceSilver M) fun N Q ↦ RowPreserving N.carrier Q :=
    supplies_niceSilver_finitelyDecisive.mono fun _ _ h ↦
      PartitionPromise.rowPreserving_of_finitelyDecisive h
  refine ⟨C, B, A, e, X, L, fun _ ↦ ⟨⟨supplies_niceSplit.mono fun _ _ ⟨h, he⟩ ↦
      he ▸ isPicIn_split h, supplies_niceSplit.mono fun _ _ ⟨h, he⟩ ↦ he ▸ givesBounding_split h,
      niceSplit_small⟩, supplies_niceSplit.mono fun W Q ⟨h, he⟩ ↦ ?_,
      fun e _ ↦ hr1.mono fun _ _ h ↦ h e, fun _ ↦ hr1⟩,
    fun _ ↦ ⟨⟨supplies_niceSilver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_silver h,
      supplies_niceSilver_givesBounding, niceSilver_small⟩,
      supplies_niceSilver.mono fun W Q ⟨h, he⟩ ↦ ?_,
      fun e _ ↦ hr2.mono fun _ _ h ↦ h e, fun _ ↦ hr2⟩,
    ⟨isBackdrop_wide M, supplies_wide_preservesLines M (C := C) (Ω := Index M.carrier) (B := B)
      aleph2In_mem isOrdinal_aleph2In fun W _ θ N hm hN ↦ (hp W hm hN).2,
      fun e he ↦ supplies_wide_rowPreservingFor M aleph2In_mem isOrdinal_aleph2In he, nofun⟩⟩
  · exact he ▸ preservesLines_split h fun θ N hm hN ↦ (hq W.carrier hm hN).2
  · refine he ▸ preservesLines_silver h fun θ N hm hN ↦ ?_
    rw [finSubsets_eq h cells_mem]
    exact (hq W.carrier hm hN).1

section Iteration

variable {T T' s b : ZFSet.{u}} (hT : T ∈ M.carrier) (hT' : T' ∈ M.carrier)

/-- Splitting trees at the limit stages in `T`, Silver forcing at those in `T'`, and the iterands of
`R` at all other stages. -/
private noncomputable def limitTrees (R : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix (niceSplit M) (mix (niceSilver M) R (inter_mem hT' limits_mem)) (inter_mem hT limits_mem)

variable {R C : CSIterSpec M (aleph2In M.carrier)} (hs : s ∈ M.carrier)

private theorem sameStage_limitTrees {β : ZFSet.{u}} (h : β ∉ s) (h' : β ∉ limits M) :
    SameStage (mix C (limitTrees hT hT' R) hs) R β :=
  (SameStage.mix_right hs h).trans <|
    (SameStage.mix_right _ fun h ↦ h' (ZFSet.mem_inter.mp h).2).trans
      (SameStage.mix_right _ fun h ↦ h' (ZFSet.mem_inter.mp h).2)

/-- The iterands of the free stages occur at arbitrarily late stages. -/
private theorem cofinally_limitTrees (hB : IsClearBook M b)
    (hbs : ∀ β ∈ aleph2In M.carrier, ∀ x, ZFSet.pair β x ∈ b → x = ∅ ∨ tag ∈ x → β ∉ s)
    {x : ZFSet.{u}} (hx : x ∈ PartitionForcing.Small M.carrier) (hx' : x = ∅ ∨ tag ∈ x)
    {J : CSIterSpec M (aleph2In M.carrier)} (hJ : ∀ β ∈ aleph2In M.carrier, β ∉ limits M →
      β ∉ nexts M → ZFSet.pair β x ∈ b → SameStage R J β)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies J Φ) :
    Cofinally (mix C (limitTrees hT hT' R) hs) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hfree, hb⟩ := hB.free.2 x hx α hα
  exact ⟨β, hβ, hαβ, fun hβ K hK ↦ ((sameStage_limitTrees hT hT' hs (hbs β hβ x hb hx')
    hfree.1).trans (hJ β hβ hfree.1 hfree.2.1 hb)).stage h hβ hK⟩

variable (D : BoundedQSet.Ground M.carrier) (hb : b ∈ M.carrier)

/-- **The last model** with trivial automorphisms and unseparated steps. -/
private theorem last_model {n part sh : Bool} {C X p : ZFSet.{u}} (hGCH : GCHIn M.carrier)
    (hB : IsClearBook M b) (L : PartitionQSet.Lines M.carrier C D.B D.A D.e X)
    (hpM : p ∈ M.carrier) (hp : FarQSetRows.IsCoding p)
    (h1 : Reaching M.carrier T) (h2 : Reaching M.carrier T') (h12 : ∀ α ∈ T, α ∉ T')
    (hsl : ∀ β ∈ s, β ∉ limits M) (hR : IsGood n C D.B X (limitTrees hT hT' R))
    (hcodes : CodesOccur D hb (mix (taskSpec D hb) (limitTrees hT hT' R) hs))
    (hn : n = true → Cofinally (mix (taskSpec D hb) (limitTrees hT hT' R) hs) MakesMeagre)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (last (mix (taskSpec D hb) (limitTrees hT hT' R) hs)) G)
    (hP : part ↔ ClosedPartitionIn (M.extend _ hG).carrier)
    (hTr : sh ↔ ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    letI := (M.extend _ hG).model
    (UniverseProfile.withQSet true false false false n false part sh).Holds
      (M.extend _ hG).carrier ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      AutomorphismsInducedIn (M.extend _ hG).carrier ∧
      UnseparatedStepsIn (M.extend _ hG).carrier := by
  have := (M.extend _ hG).model
  have hCH := gchIn_implies_chIn hGCH
  let S := mix (taskSpec D hb) (limitTrees hT hT' R) hs
  have hAll : AllPic S := allPic_mix _ (supplies_task_isPicIn D hb) hR.backdrop.pic
  have hprop := hAll.proper
  have hstage {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies (taskSpec D hb) Φ)
      (h' : Supplies (limitTrees hT hT' R) Φ) {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
      {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K) :
      Φ (M.extend _ hK) ((csIterStageQ M S hγ).eval hK) :=
    Forcing.CreatureTower.supplies_mix hs h h' γ hγ _ rfl _ (csIterStageQ_QP _ hγ)
      (csIterStageQ_Qle _ hγ) (csIterStageQ_Qone _ hγ) K hK
  have hbd {γ : ZFSet.{u}} (hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M S hγ) K) :
      Forcing.PartitionForcing.Different.Bounding M.carrier (M.extend _ hK).carrier :=
    PartitionForcing.Different.bounding_iteration hprop (fun _ hγ _ hK _ hH ↦
      hstage (supplies_task_givesBounding D hb) hR.backdrop.bounding hγ hK _ hH) _ hγ _ hK
  have hsm : (last S).P ⊆ PartitionForcing.Small M.carrier :=
    PartitionForcing.Different.small_conditions_of_stage _ (hAll.aleph2CC hCH)
      (FarQSetRows.mix_small hs (fun _ _ hcc h ↦ taskData_small D hcc h) hR.backdrop.small) _ _
  have hQ := existsQSetIn_of_codesOccur D hb L.setting
    (fun β hβ K hK _ hf ↦ (hbd hβ hK).dominated hf) hprop (hAll.aleph2CC hCH) hsm
    hB.isBookkeeping.1 hcodes hG
  have hc : ContinuumEqAleph2In (M.extend _ hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      (powerAleph1EqContinuumIn_implies_not_chIn hQ.powerAleph1EqContinuumIn),
        hAll.continuum_le hCH hG⟩
  have hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
    (hbd (ZFSet.mem_insert _ _) hG).dominatingNumberEqAleph1In
      (subset_genericExtension _ hG.one_mem) hCH
        (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)
  have hu : n ↔ ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
    cases n
    · exact iff_of_false Bool.false_ne_true (not_not_intro (csIter_meagreUniformityEqAleph1In hCH
        isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦
          hstage (Φ := fun N Q ↦ RowPreserving N.carrier Q) (supplies_task_rowPreserving D hb)
            (hR.rows rfl) hγ hK) (ZFSet.mem_insert _ _) hG))
    · exact iff_of_true rfl (hAll.not_meagreUniformity hCH hG (hn rfl))
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hl {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
      (h : CountablyBounded (M.extend _ hG).carrier ξ) : ξ ∈ limits M := by
    have hli := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hξ)
      (hsub (TransitiveModel.trans aleph2In_mem hξ)) h
    exact ZFSet.mem_sep.mpr ⟨hξ, fun y hy ↦ ⟨_, hli.2.2 y hy, ZFSet.mem_insert _ _⟩⟩
  have h2row (e : ZFSet.{u}) (he : RowsOfTwo e) {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
      {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K) :
      RowPreservingFor (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) e :=
    hstage (Φ := fun N Q ↦ RowPreservingFor N.carrier Q e)
      ((supplies_task_rowPreserving D hb).mono fun _ _ h ↦ h e) (hR.two e he) hγ hK
  refine ⟨(InvariantValues.of_dominating hd hu hP).holds_withQSet hc hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
      (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd)) hTr, hc,
    automorphismsInducedIn_of_silver_of_catching hAll hCH
      (fun γ hγ K hK c₀ c₁ hc ↦ h2row _ (rowsOfTwo_digits hc) hγ hK) hG h2 h1
      (fun ξ hξ hξT h ↦ ?_) fun ξ hξ hξT h ↦ ?_,
    FarQSetRows.unseparatedStepsIn_finalModel hAll hCH hpM hp
      (fun γ hγ K hK ↦ h2row _ (rowsOfTwo_pairRows hp) hγ hK) hG⟩
  · have hx := hl hξ h
    exact (((SameStage.mix_right hs fun h ↦ hsl ξ h hx).trans (SameStage.mix_right _ fun h ↦
      h12 ξ (ZFSet.mem_inter.mp h).1 hξT)).trans (SameStage.mix_left _
        (ZFSet.mem_inter.mpr ⟨hξT, hx⟩))).stage supplies_niceSilver hξ _
  · have hx := hl hξ h
    exact ((SameStage.mix_right hs fun h ↦ hsl ξ h hx).trans (SameStage.mix_left _
      (ZFSet.mem_inter.mpr ⟨hξT, hx⟩))).stage supplies_niceSplit_catching hξ _

/-- The iteration uses the posets which add free sequences at the stages outside `T` and `T'`. -/
private theorem usesFreeOn_limitTrees (F : FarRelationRows.Book M) {U : ZFSet.{u}}
    (h1 : ∀ α ∈ T, α ∉ U) (h2 : ∀ α ∈ T', α ∉ U) (h : ∀ β ∈ s, β ∉ limits M ∧ β ∉ nexts M) :
    UsesFreeOn F U (mix C (limitTrees hT hT' (guessStages F R)) hs) where
  limit β hβ hU := by
    have h0 : β ∉ s := fun hs ↦ (h β hs).1 hβ
    have h3 : β ∉ T ∩ limits M := fun h ↦ h1 β (ZFSet.mem_inter.mp h).1 hU
    have h4 : β ∉ T' ∩ limits M := fun h ↦ h2 β (ZFSet.mem_inter.mp h).1 hU
    simp only [FarQSetRows.SameStage, limitTrees, guessStages, mix, ite_eq_right h0,
      ite_eq_right h3, ite_eq_right h4, ite_eq_left hβ, and_self]
  next β hl hβ := by
    have h0 : β ∉ s := fun hs ↦ (h β hs).2 hβ
    have h3 : β ∉ T ∩ limits M := fun h ↦ hl (ZFSet.mem_inter.mp h).2
    have h4 : β ∉ T' ∩ limits M := fun h ↦ hl (ZFSet.mem_inter.mp h).2
    simp only [FarQSetRows.SameStage, limitTrees, guessStages, mix, ite_eq_right h0,
      ite_eq_right h3, ite_eq_right h4, ite_eq_right hl, ite_eq_left hβ, and_self]

end Iteration

/-- **Trivial automorphisms, `Q`-sets, steps of towers and free sequences.** There is a model of
`𝔡 = ℵ₁` and `𝔠 = 2^ℵ₁ = ℵ₂` with an uncountable `Q`-set, in which each automorphism of the subsets
of `ω` modulo finite sets is induced by a relation with finite rows and every increasing `ω₁`-tower
has two classes of steps which no set separates. The arguments say whether `non(ℳ) > ℵ₁`, whether
Cantor space has a partition into `ℵ₁` nonempty closed sets, and whether there are no Souslin trees.
In the last case every splitting relation of being far has a free sequence of length `ω₁`. -/
theorem exists_qSet_automorphismsInduced_steps (n part sh : Bool) : ∃ N : CTM.{u},
    letI := N.model
    (UniverseProfile.withQSet true false false false n false part sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧
      UnseparatedStepsIn N.carrier ∧ (sh = true → SplittingFarHasFreeSequenceIn N.carrier) := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hDS := diamondStatIn_of_satisfies_axL hL
  obtain ⟨b, hb, hB⟩ := FarQSetRows.exists_isClearBook hGCH
  have hBk := hB.isBookkeeping
  obtain ⟨C, B, A, e, X, L, hsplit, hsilver, hwide⟩ := exists_lines_good hCH
  obtain ⟨p, hpM, hp⟩ := FarQSetRows.exists_isCoding M.carrier
  obtain ⟨T, hT, T', hT', U, -, g, hg, h1, h2, hgg, hTd, hTd', hgU⟩ :=
    exists_guess_beside_reaching hDS
  obtain ⟨F₀⟩ := FarRelationRows.exists_book M hDS
  let F : FarRelationRows.Book M := { F₀ with g := g, g_mem := hg, guessing := hgg }
  let D : BoundedQSet.Ground M.carrier :=
    ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  -- The iterand at the late free stages.
  let R₀ := if n then wideSpec M aleph2In_mem isOrdinal_aleph2In else niceSilver M
  have hR₀ : IsGood n C B X R₀ := by
    cases n
    exacts [hsilver _, hwide]
  have hR₀S : Supplies R₀ PreservesSouslin := by
    cases n
    exacts [supplies_niceSilver_preservesSouslin, supplies_wide_preservesSouslin M _ _]
  have hR₀n (hn : n = true) : Supplies R₀ MakesMeagre := by
    subst hn
    exact supplies_wide_makesMeagre M _ _
  let R := if sh then guessStages F (twoIterands hb R₀ (smallTreeSpec M)) else R₀
  have hR : IsGood n C B X R := by
    cases sh
    · exact hR₀
    · exact (isGood_filler FarQSetRows.isFiller_inf).mix ((isGood_filler
        (FarQSetRows.isFiller_free F)).mix (hR₀.mix (isGood_filler isFiller_smallTree)
          (emptyStages_mem hb)) FarRelationRows.nexts_mem) limits_mem
  have hT0 : IsGood n C B X (limitTrees hT hT' R) := (hsplit n).mix ((hsilver n).mix hR _) _
  have hf := isFunction_of_isFunc hBk.1
  have hempty {β x : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hx : ZFSet.pair β x ∈ b) :
      β ∈ emptyStages M b ↔ x = ∅ :=
    ZFSet.mem_sep.trans ((and_iff_right hβ).trans
      ⟨fun h ↦ hf.2 _ _ _ hx h, fun h ↦ h ▸ hx⟩)
  have hRR₀ (β) (hβ : β ∈ aleph2In M.carrier) (h : β ∉ limits M) (h' : β ∉ nexts M)
      (hx : ZFSet.pair β ∅ ∈ b) : SameStage R R₀ β := by
    cases sh
    · exact ⟨rfl, rfl, rfl⟩
    · exact ((SameStage.mix_right limits_mem h).trans (SameStage.mix_right _ h')).trans
        (SameStage.mix_left _ ((hempty hβ hx).mpr rfl))
  have hRS (hsh : sh = true) (β) (hβ : β ∈ aleph2In M.carrier) (h : β ∉ limits M)
      (h' : β ∉ nexts M) (hx : ZFSet.pair β (ZFSet.pair ∅ ∅) ∈ b) :
      SameStage R (smallTreeSpec M) β := by
    subst hsh
    refine ((SameStage.mix_right limits_mem h).trans (SameStage.mix_right _ h')).trans
      (SameStage.mix_right _ fun he ↦ ?_)
    exact ZFSet.notMem_empty tag (((hempty hβ hx).mp he).subset (ZFSet.mem_pair.mpr (.inl rfl)))
  -- The last model, for the two sets of stages with a task.
  have key {s : ZFSet.{u}} (hs : s ∈ M.carrier) (hsf : ∀ β ∈ s, β ∉ limits M ∧ β ∉ nexts M)
      (hbs : ∀ β ∈ aleph2In M.carrier, ∀ x, ZFSet.pair β x ∈ b → x = ∅ ∨ tag ∈ x → β ∉ s)
      (hcodes : CodesOccur D hb (mix (taskSpec D hb) (limitTrees hT hT' R) hs))
      (hP : ∀ G (hG : IsGeneric (last (mix (taskSpec D hb) (limitTrees hT hT' R) hs)) G),
        part ↔ ClosedPartitionIn (M.extend _ hG).carrier) : ∃ N : CTM.{u},
      letI := N.model
      (UniverseProfile.withQSet true false false false n false part sh).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧
        UnseparatedStepsIn N.carrier ∧
        (sh = true → SplittingFarHasFreeSequenceIn N.carrier) := by
    obtain ⟨G, hG, -⟩ := exists_generic M
      (last (mix (taskSpec D hb) (limitTrees hT hT' R) hs)) (ForcingPoset.one_mem_P _)
    have hAll : AllPic (mix (taskSpec D hb) (limitTrees hT hT' R) hs) :=
      allPic_mix _ (supplies_task_isPicIn D hb) hT0.backdrop.pic
    have hTr : sh ↔ ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
      cases sh with
      | false =>
        obtain ⟨W, hW, hWT⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
        have hS : Supplies (mix (taskSpec D hb) (limitTrees hT hT' R) hs) PreservesSouslin :=
          Forcing.CreatureTower.supplies_mix hs (supplies_task_preservesSouslin D hb)
            (Forcing.CreatureTower.supplies_mix _
              (supplies_niceSplit.mono fun _ _ ⟨h, he⟩ ↦ he ▸ preservesSouslin_split h)
              (Forcing.CreatureTower.supplies_mix _ supplies_niceSilver_preservesSouslin hR₀S))
        have hWG := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH hTK ↦
          hS γ hγ _ rfl _ (csIterStageQ_QP _ hγ) (csIterStageQ_Qle _ hγ) (csIterStageQ_Qone _ hγ)
            K hK H hH W (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _
              (ZFSet.mem_insert _ _) G hG
        exact iff_of_false Bool.false_ne_true (not_not_intro
          ⟨W, subset_genericExtension _ hG.one_mem hW, hWG⟩)
      | true =>
        exact iff_of_true rfl (not_existsBinarySouslinTreeIn_of_smallTree
          hAll hCH (fun _ h ↦ cofinally_limitTrees hT hT' hs hB hbs
            (PartitionForcing.small_pair PartitionForcing.small_empty
              PartitionForcing.small_empty) (.inr (ZFSet.mem_pair.mpr (.inl rfl)))
              (hRS rfl) h) hG)
    obtain ⟨hh, hc, ha, hu⟩ := last_model hT hT' hs D hb hGCH hB L hpM hp h1 h2
      (fun α h ↦ (hTd α h).1) (fun β h ↦ (hsf β h).1) hT0 hcodes
      (fun hn ↦ cofinally_limitTrees hT hT' hs hB hbs PartitionForcing.small_empty (.inl rfl)
        hRR₀ (hR₀n hn))
      hG (hP G hG) hTr
    refine ⟨_, hh, hc, ha, hu, fun hsh ↦ ?_⟩
    subst hsh
    exact (usesFreeOn_limitTrees hT hT' hs F (fun α h ↦ (hTd α h).2) hTd'
      hsf).splittingFarHasFreeSequenceIn hgU hAll hGCH
        (PartitionForcing.Different.small_conditions_of_stage _ (hAll.aleph2CC hCH)
          (FarQSetRows.mix_small hs (fun _ _ hcc h ↦ taskData_small D hcc h) hT0.backdrop.small)
            _ _) hG
  cases part with
  | false =>
    have ho := tasksOccur_withOneSided D hb (T := limitTrees hT hT' R) hBk.1 hBk.2
    have hAll := allPic_withOneSided D hb hT0.backdrop
    exact key (tasks_mem hb) hB.tasks_free hB.notMem_tasks (ho.codesOccur D hb) fun G hG ↦
      iff_of_false Bool.false_ne_true (BoundedQSet.not_closedPartitionIn_of_avoiding
        (avoiding_of_tasksOccur D hb hAll.proper (hAll.aleph2CC hCH)
          (small_withOneSided D hb hT0.backdrop hCH) hBk.1 ho hG))
  | true =>
    exact key (PartitionQSet.codes_mem hb) hB.codes_free hB.notMem_codes
      (codesOccur_withOneSidedCodes D hb hBk.1 hBk.2) fun G hG ↦
        iff_of_true rfl (L.closedPartitionIn (allPic_withOneSidedCodes D hb hT0.backdrop).proper
          (fun _ hγ _ hK ↦ withOneSidedCodes_preservesLines D hb L.params hf hT0.lines hγ hK) hG)

assert_standard_axioms exists_qSet_automorphismsInduced_steps

end TopologyByExample.SplittingTrees
