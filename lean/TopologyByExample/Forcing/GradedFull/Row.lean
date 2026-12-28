/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.Guess
public import TopologyByExample.Forcing.GradedFull.OneStep
public import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.BoundedQSet.Realised

/-!
# Uncountable `Q`-sets and countably compact dense systems

A system of neighbourhoods that guesses graded families in the ground model remains full
through an iteration that guards the lists of hits at each stage. This gives a countably
compact dense system in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel ProperIteration PPointLimit BoundedQSet PartitionForcing.Different
open SubOstaszewski
open LaverHitting.Successor (stage)
open PartitionForcing hiding stagePoset

section Stages

variable {M : CTM.{u}} (D : Ground M.carrier) {b w : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- In extensions with the same `ω₁`, the forcing `Q` has guarded generic conditions for the dense
systems of the ground model, for all submodels which contain the system, the parameters of the
coding forcings and the parameter `w`, and for lists with hits for all late points. -/
@[expose] def KeepsLists (w : ZFSet.{u}) (W : CTM.{u}) (Q : ForcingPoset W.carrier) : Prop :=
  aleph1In W.carrier = aleph1In M.carrier → M.carrier ⊆ W.carrier → ∀ T ∈ M.carrier,
    IsDenseSystemIn M.carrier T → ∀ θ N L, D.A ∈ N → D.B ∈ N → D.e ∈ N → rndBinSeqs ∈ N →
      w ∈ N → T ∈ N → ListFor W.carrier T D.B N L →
        OneStep W.carrier Q θ N (graded W.carrier) (rows W.carrier) (rel W.carrier T)
          (hitSet W.carrier T D.B N (Model.height W.carrier N) L)

/-- The forcings for the tasks have guarded generic conditions. -/
theorem supplies_task_keepsLists : Supplies (spec M D hb) (KeepsLists D w) :=
  (mixData D).supplies_spec hb fun _ hN _ _ hc hg _ hsub _ hT _ _ _ _ hA hB he hS _ _ _ ↦
    oneStep_mix (hx := hc) (hg := hg) (isIndex_of_subset hN) (hsub hT) hA hB he hS

/-- **Iterations over a model of `♢*`.** If all iterands of a proper iteration of length `ω₂` have
guarded generic conditions for lists with hits for all late points, then the last model has a
countably compact dense system. -/
theorem existsCompactDenseSystemIn_of_stages (hdia : DiamondStarIn M.carrier)
    (ht : IsTower M.carrier (aleph1In M.carrier) D.B D.A) (hw : w ∈ M.carrier)
    {S : CSIterSpec M (aleph2In M.carrier)} (hproper : CSIterAllProper M S)
    (h : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      KeepsLists D w (M.extend _ hK) ((csIterStageQ M S hγ).eval hK)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsCompactDenseSystemIn (M.extend _ hG).carrier := by
  obtain ⟨T, hT, hTd, hg⟩ := exists_guesses hdia D.memB ht
  let v := ZFSet.pair w (ZFSet.pair (ZFSet.pair D.A D.B) (ZFSet.pair D.e rndBinSeqs))
  have hv : v ∈ M.carrier :=
    pair_mem hw (pair_mem (pair_mem D.memA D.memB) (pair_mem D.meme rndBinSeqs_mem))
  refine existsCompactDenseSystemIn_of_full (subset_genericExtension _ hG.one_mem)
    (ProperIteration.iter_aleph1 hproper (ZFSet.mem_insert _ _) hG) hT hTd
    (isFullIn_iteration_of_guesses S hproper (isLimitOrdinal_aleph2In).2.2 hT D.memB hTd hg hv ?_
      hG)
  intro θ N hm hvN L hL γ hγ hγN hP hle ho K hK hTN hl
  obtain ⟨hwN, h0⟩ := hm.unpair hvN
  obtain ⟨h1, h2⟩ := hm.unpair h0
  obtain ⟨hA, hB⟩ := hm.unpair h1
  obtain ⟨he, hs⟩ := hm.unpair h2
  have sub {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ genericSubmodel (stage S hγ) N K :=
    (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨_, hm.check_mem ho hx,
      isName_check (stage S hγ).one_mem_P x, val_check hK.one_mem x⟩
  exact h γ hγ K hK (ProperIteration.iter_aleph1 hproper (ZFSet.mem_insert_of_mem _ hγ) hK)
    (subset_genericExtension _ hK.one_mem) T hT hTd θ _ L (sub hA) (sub hB) (sub he) (sub hs)
    (sub hwN) hTN hl

end Stages

end TopologyByExample.Forcing.GradedFull
