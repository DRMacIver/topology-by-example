/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.BoundedQSet.Tree
public import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
public import TopologyByExample.Forcing.RandomGuess.CodeProper
public import TopologyByExample.Forcing.RandomGuess.MillerStep
public import TopologyByExample.Forcing.TestSystems.Supply
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.RandomGuess.CodeQSet
import TopologyByExample.Forcing.RandomGuess.Fatou
import TopologyByExample.Forcing.RandomGuess.MergeTests
import TopologyByExample.Forcing.RandomGuess.SystemCodes
import TopologyByExample.Forcing.RandomGuess.TotallyProperParam
import TopologyByExample.Forcing.RandomGuess.Uniformity
import TopologyByExample.Forcing.BoundedQSet.Tasks

/-!
# The iteration of coding posets with another iterand

We iterate `ω₂` times with countable support. A bookkeeping function gives sets of countable
ordinals, which are coded relative to the points of the stages of the ground model. At the other
stages we use the iterands of an arbitrary iteration with the one-step property for all systems of
tests. Then there are good submodels at all stages. So in the last model there is an uncountable
`Q`-set, and `non(ℳ) = cov(ℳ) = ℵ₁`.

The one-step property of the coding posets is a hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open PartitionTight PPointLimit Encodable IsGround
open SuppliedRates (Family supplied_iterate)
open RowHitting (TotallyProper)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ι r O J p₀ : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

/-! ### Parameters -/

/-- Each submodel with the parameter `z` contains the sets `O`, `J` and `p₀`, and the sets of all
sequences of tests which are needed for the one-step properties. -/
def Suits (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) (O J p₀ : ZFSet.{u})
    (N : Set ZFSet.{u}) [TransitiveModel N] (z : ZFSet.{u}) : Prop :=
  ∀ θ K, Model N θ K → z ∈ K → (O ∈ K ∧ J ∈ K ∧ primSet ∈ K ∧ p₀ ∈ K) ∧
    powersetIn N (ZFSet.prod grid (sys V U ∅).A) ∈ K ∧
      powersetIn N (ZFSet.prod ZFSet.omega (sys V U ∅).B) ∈ K

/-- There are parameters which consist of a set of the ground model and of the power set of another
such set. -/
theorem exists_suits (h : IsGround V ι r U) (hO : O ∈ V) (hJ : J ∈ V) (hp : p₀ ∈ V) :
    ∃ z₀ ∈ V, ∃ C ∈ V, ∀ (N : Set ZFSet.{u}) [TransitiveModel N], V ⊆ N →
      Suits V U O J p₀ N (ZFSet.pair z₀ (powersetIn N C)) := by
  have h0 : ∅ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero
    omega_mem_aleph1In
  have hi := h.isIn ⟨∅, h0, rfl⟩
  have hω := omega_mem (M := V)
  let a := ZFSet.prod grid (sys V U ∅).A
  let b := ZFSet.prod ZFSet.omega (sys V U ∅).B
  have ha : a ∈ V := prod_mem (prod_mem hω hω) hi.A
  have hb : b ∈ V := prod_mem hω hi.B
  refine ⟨ZFSet.pair (ZFSet.pair (ZFSet.pair O J) (ZFSet.pair primSet p₀)) (ZFSet.pair a b),
    pair_mem (pair_mem (pair_mem hO hJ) (pair_mem primSet_mem hp)) (pair_mem ha hb), a ∪ b,
    union_mem ha hb, fun N _ hVN θ K hm hz ↦ ?_⟩
  have hpr {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ K) :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  obtain ⟨hz, hC⟩ := hpr hz
  obtain ⟨h1, h2⟩ := hpr hz
  obtain ⟨h3, h4⟩ := hpr h1
  obtain ⟨haK, hbK⟩ := hpr h2
  have hne : ∃ x, x ∈ K := ⟨_, hC⟩
  have key {x : ZFSet.{u}} (hx : x ∈ K) (hxC : x ⊆ a ∪ b) (hxV : x ∈ V) :
      powersetIn N x ∈ K := by
    have := sep_mem_model hm hC (R := fun y ↦ ∀ w ∈ y, w ∈ x) (by bdef hne)
    refine (ZFSet.ext fun y ↦ ?_ : powersetIn N x = _) ▸ this
    rw [ZFSet.mem_sep, mem_powersetIn (hVN hxV), mem_powersetIn (hVN (union_mem ha hb))]
    exact ⟨fun ⟨h, hs⟩ ↦ ⟨⟨h, hs.trans hxC⟩, fun _ hw ↦ hs hw⟩,
      fun ⟨⟨h, _⟩, hs⟩ ↦ ⟨h, fun _ hw ↦ hs _ hw⟩⟩
  exact ⟨⟨(hpr h3).1, (hpr h3).2, (hpr h4).1, (hpr h4).2⟩,
    key haK (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) ha,
    key hbK (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hb⟩

/-- The coding posets have the one-step property for all systems of tests of the ground model, in
all larger models with good submodels. The parameter must contain a set `p₀` and the set of all
double sequences of tests. -/
def CodeStep (h : IsGround V ι r U) (p₀ : ZFSet.{u}) : Prop :=
  ∀ (N : CTM.{u}) (hVN : V ⊆ N.carrier), Supplied N.carrier (systems V U) →
    ∀ T ∈ systems V U, ∀ (Y : ZFSet.{u}) (hY : Y ∈ N.carrier) (z : ZFSet.{u}),
      (∀ θ K, Model N.carrier θ K → z ∈ K →
        p₀ ∈ K ∧ powersetIn N.carrier (ZFSet.prod grid T.A) ∈ K) →
        OneStep N T (codePoset h hVN hY) z

/-- The one-step property for all systems of the ground model and all suitable parameters. -/
def SystemSteps (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) (O J p₀ : ZFSet.{u})
    (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  V ⊆ N.carrier → ∀ T ∈ systems V U, ∀ z, Suits V U O J p₀ N.carrier z → OneStep N T Q z

omit [TransitiveModel V] in
/-- Systems of the ground model belong to larger models. -/
private theorem isIn_of_subset {T : TestSystem.{u}} {W : Set ZFSet.{u}} (hT : T.IsIn V)
    (hVW : V ⊆ W) : T.IsIn W :=
  ⟨hVW hT.A, hVW hT.W, hVW hT.bad, hVW hT.B, hVW hT.U, hVW hT.hit, hVW hT.X, hVW hT.K⟩

/-- Miller forcing has the one-step property for the systems of the ground model. -/
theorem steps_miller (h : IsGround V ι r U) (hm : ∀ T ∈ systems V U, T.Merges O J)
    (N : CTM.{u}) : SystemSteps V U O J p₀ N (millerPoset N.carrier) := by
  intro hVN T hT z hz
  refine oneStep_miller (isIn_of_subset (h.isIn hT) hVN) (hm T hT) fun {θ K} hK hzK hTK hG ↦ ?_
  obtain ⟨⟨h1, h2, h3, -⟩, h4, -⟩ := hz θ K hK hzK
  obtain ⟨δ, hδ, rfl⟩ := hT
  exact ⟨h1, h2, h4, IsGround.fatouAt hK h3 ⟨δ, hδ, rfl⟩ hTK hG⟩

/-- Totally proper posets have the one-step property for the systems of the ground model. -/
theorem steps_totallyProper (h : IsGround V ι r U) {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : TotallyProper N.carrier Q) : SystemSteps V U O J p₀ N Q := by
  intro hVN T hT z hz
  refine oneStep_of_powersets hQ (isIn_of_subset (h.isIn hT) hVN) fun θ K hK hzK _ ↦ ?_
  obtain ⟨-, h1, h2⟩ := hz θ K hK hzK
  obtain ⟨δ, hδ, rfl⟩ := hT
  exact ⟨h1, h2⟩

/-- The trivial poset is totally proper. -/
private theorem totallyProper_onePoset (N : Set ZFSet.{u}) [TransitiveModel N] :
    TotallyProper N (onePoset N) := by
  intro θ _ _ _ _ K _ _ _ t ht htK
  refine ⟨t, (onePoset N).le_refl t ht, fun D hD hs hd ↦ ?_⟩
  obtain ⟨d, hdD, hdt⟩ := hd t ht
  obtain rfl : d = t := (ZFSet.mem_singleton.mp (hs hdD)).trans (ZFSet.mem_singleton.mp ht).symm
  exact ⟨d, hdD, htK, hdt⟩

/-- The iterands for decoded trees have the one-step property for the systems of the ground
model. -/
theorem supplies_tree_steps {M : CTM.{u}} (h : IsGround V ι r U) {k b : ZFSet.{u}}
    (hk : k ∈ M.carrier) (hb : b ∈ M.carrier) :
    Supplies (treeSpec M hk hb) (SystemSteps V U O J p₀) :=
  (treeData M hk).supplies_spec hb fun N hN c g hc hg ↦ by
    refine steps_totallyProper h ?_
    change TotallyProper N.carrier
      (treeStage N.carrier (hN digits_mem) (hN aleph1In_mem) (hN hk) hc hg)
    by_cases ht : BoundedQSet.IsTask N.carrier (aleph1In M.carrier)
      (BoundedQSet.treeOf N.carrier (digits M.carrier) (aleph1In M.carrier) k c g)
    · rw [treeStage_tree ht]
      exact PartitionQSet.totallyProper_souslinTree _ ht.2
    · rw [treeStage_one ht]
      exact totallyProper_onePoset _

/-! ### The iteration -/

variable {M : CTM.{u}} (h : IsGround M.carrier ι r U) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The iteration which uses the coding posets at the stages with a task, and the iterands of `T` at
the others. -/
noncomputable def withCodes (T : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix ((codeDescribed h).spec hb) T (tasks_mem hb)

/-- The iterands of `T` can be used at the stages without a task. -/
structure IsCompanion (M : CTM.{u}) (U : ZFSet.{u} → Set ℕ) (O J p₀ : ZFSet.{u})
    (T : CSIterSpec M (aleph2In M.carrier)) : Prop where
  pic : Supplies T fun N Q ↦ IsPicIn N.carrier Q
  steps : Supplies T (SystemSteps M.carrier U O J p₀)
  small : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
    P.P ⊆ PartitionForcing.Small M.carrier →
      T.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier

variable {T : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- At a stage with a task the iterand is the coding poset. -/
theorem eval_task (hf : IsFunction b) {β d : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hd : ZFSet.pair β d ∈ b) (h0 : d ≠ ∅) (h1 : tag ∉ d) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withCodes h hb T) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M (withCodes h hb T) hβ).eval hK =
      (codeDescribed h).stagePoset _ hK hb (trans aleph2In_mem hβ) := by
  have hs : β ∈ tasks M b := (mem_tasks hf hβ hd).mpr ⟨h0, h1⟩
  refine (codeDescribed h).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [withCodes, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [withCodes, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [withCodes, mix, ite_eq_left hs]; rfl)

/-- The iterands for tasks are coding posets. -/
theorem supplies_code : Supplies ((codeDescribed h).spec hb) fun N Q ↦
    ∃ (hN : M.carrier ⊆ N.carrier) (Y : ZFSet.{u}) (hY : Y ∈ N.carrier), Q = codePoset h hN hY :=
  (codeDescribed h).supplies_spec hb fun _ hN _ _ hc hg ↦
    ⟨hN, _, target_mem (hN aleph1In_mem) hc hg, rfl⟩

namespace IsCompanion

variable (hT : IsCompanion M U O J p₀ T)

include hT

/-- All iterands of the mixed iteration satisfy the isomorphism condition. -/
theorem allPic : AllPic (withCodes h hb T) :=
  allPic_mix _ ((supplies_code h hb).mono fun _ _ ⟨hN, _, hY, he⟩ ↦
    he ▸ isPicIn_codePoset h hN hY) hT.pic

/-- The conditions of the mixed iteration are small. -/
theorem small_conditions (hCH : CHIn M.carrier) :
    (csIterPoset M (withCodes h hb T) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier := by
  refine small_conditions_of_stage _ ((hT.allPic h hb).aleph2CC hCH) (fun γ P hcc hs ↦ ?_) _ _
  by_cases h' : γ ∈ tasks M b
  · simp only [withCodes, mix, ite_eq_left h']
    have hX : codeT.{u} fullTree ⊆ ZFSet.omega := natSet_subset _
    refine (codeDescribed h).names_small hcc hs (fun x hx ↦ small_trans omega_small (hX hx)) ?_
    exact hasInjectionIn_of_subset fullTree_mem fun x hx ↦ omega_subset_alephNatIn 1 (hX hx)
  · simp only [withCodes, mix, ite_eq_right h']
    exact hT.small γ P hcc hs

/-- **There are good submodels at all stages of the iteration.** -/
theorem supplied (hO : O ∈ M.carrier) (hJ : J ∈ M.carrier) (hp : p₀ ∈ M.carrier)
    (hm : ∀ T ∈ systems M.carrier U, T.Merges O J) (hstep : CodeStep h p₀) {β : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hG : IsGeneric (csIterPoset M (withCodes h hb T) hβ) G) :
    Supplied (M.extend _ hG).carrier (systems M.carrier U) := by
  obtain ⟨z₀, hz₀, C, hC, hz⟩ := exists_suits h hO hJ hp
  obtain ⟨F, hF, hFc⟩ := h.exists_systemCodes
  obtain ⟨z₁, hz₁, hzg⟩ := h.exists_param ∅ (empty_mem _)
  have h0 : ∅ ∈ aleph1In M.carrier := isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero
    omega_mem_aleph1In
  have hfam : Family M (systems M.carrier U) (sys M.carrier U ∅) {(sys M.carrier U ∅).W} F O J
      (zfNat (encode ([] : List PartitionTight.Str))) z₁ :=
    { set_mem := hF
      coded := hFc
      eq := by rintro _ ⟨δ, hδ, rfl⟩; rfl
      isIn := fun _ hT ↦ h.isIn hT
      isIn' := h.isIn ⟨∅, h0, rfl⟩
      rates_mem := singleton_mem (h.isIn ⟨∅, h0, rfl⟩).W
      up_mem := hO
      index_mem := hJ
      merges := by
        rintro _ ⟨δ, hδ, rfl⟩
        exact hm _ ⟨δ, hδ, rfl⟩
      test_mem := nil_mem_sys _ _ _
      test_small := ⟨_, ZFSet.mem_singleton.mpr rfl, nil_light _ _ _⟩
      param_mem := hz₁
      good := fun θ N hN hzN ↦ by
        obtain ⟨-, -, -, -, h1, h2⟩ := hzg θ N hN hzN
        exact ⟨_, ⟨_, hN.height_mem, rfl⟩, h1, goodR_singleton.mpr h2⟩ }
  refine supplied_iterate hfam (hT.allPic h hb).proper hz₀ hC (fun γ hγ K hK hs T' hT' ↦ ?_) hβ hG
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hsu := hz _ hsub
  change OneStep _ T' _ _
  by_cases ht : γ ∈ tasks M b
  · obtain ⟨hN, Y, hY, he⟩ := mix_of_mem _ (supplies_code h hb) hγ ht hK
    refine (congrArg (fun Q ↦ OneStep _ T' Q _) he).mpr 
      (hstep _ hN hs T' hT' Y hY _ fun θ N hN hzN ↦ ?_)
    obtain ⟨⟨-, -, -, h1⟩, h2, -⟩ := hsu θ N hN hzN
    obtain ⟨δ, hδ, rfl⟩ := hT'
    exact ⟨h1, h2⟩
  · exact mix_of_notMem _ hT.steps hγ ht hK hsub T' hT' _ hsu

end IsCompanion

end TopologyByExample.Forcing.RandomGuess
