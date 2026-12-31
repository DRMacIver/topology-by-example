/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderPoints.Copy
public import TopologyByExample.Forcing.NoNewReals.Induct
import TopologyByExample.Forcing.CompactChains.Closed.Common
import TopologyByExample.Forcing.LadderChains.Copy
import TopologyByExample.Forcing.LadderRows.Bounds
import TopologyByExample.Forcing.LadderRows.Souslin
import TopologyByExample.Forcing.PointChains.Trees.Table

/-!
# Fusion with small copies of the ladder forcing

The full ladder forcing admits lower bounds for chains meeting the
dense sets of a model whose height is outside the ladder index set.
We arrange for both the order and its copy to be available in every
lifted model. This gives the same lower bounds in the copy, and
simultaneous masters over chains of models of arbitrary heights.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel NoNewReals ProperIteration PPointLimit

variable {M : CTM.{u}} {κ o : ZFSet.{u}}

/-- Tabulate the names of the original iterand, even if the iteration uses a copy. -/
theorem Iterand.table (I : Iterand M) {A : CSIterSpec M κ}
    (h : TopName A (ZFSet.prod κ {o})) :
    ∃ u, TopName A u ∧ ∀ i (hi : i ∈ κ) G (hG : IsGeneric (before A hi) G) K,
      StageParameters (before A hi) u i G K →
        let Q := I.poset (trans A.κ_mem hi) _ rfl hG
        Q.P ∈ K ∧ Q.le ∈ K := by
  have hd : DefTerm M.carrier (fun ρ ↦ I.stageQP (ρ 0) (ρ 1) (ρ 2)) :=
    ⟨fun _ h ↦ I.stageQP_mem (h 0) (h 1) (h 2),
      I.definable_stageQP.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)⟩
  have he : DefTerm M.carrier (fun ρ ↦ I.stageQle (ρ 0) (ρ 1) (ρ 2)) :=
    ⟨fun _ h ↦ I.stageQle_mem (h 0) (h 1) (h 2),
      I.definable_stageQle.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)⟩
  obtain ⟨u, hu, hm⟩ := h.withData
    (d := fun i p l ↦ ZFSet.pair (I.stageQP i p l) (I.stageQle i p l)) (hd.pair he)
  refine ⟨u, hu, fun i hi G hG K hk ↦ ?_⟩
  dsimp only
  rw [← I.val_stageQP _ rfl (trans A.κ_mem hi) hG, ← I.val_stageQle _ rfl (trans A.κ_mem hi) hG]
  exact ⟨hk _ (I.isName_stageQP _ rfl)
      (fun θ N hN hu hiN ↦ (hN.unpair (hm i hi θ N hN hu hiN)).1),
    hk _ (I.isName_stageQle _ rfl)
      (fun θ N hN hu hiN ↦ (hN.unpair (hm i hi θ N hN hu hiN)).2)⟩

namespace LadderPoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E L θ K T : ZFSet.{u}}

/-- A chain meeting the dense sets has a lower bound at every height off the ladder system. -/
private theorem System.boundsAt (S : System V E L) (hK : Model V θ K) (hE : Model.height V K ∉ E)
    (hP : (ladderPoset V (param (aleph1In V) E L)).P ∈ K) :
    NoNewReals.Closed.BoundsAt (ladderPoset V (param (aleph1In V) E L)) K := by
  intro U hU _ hs ht hd
  have hh := S.lowerBound hK hE hP U hU hs
  obtain ⟨q, hq⟩ := hh (fun a ha b hb ↦ by
    rcases ht a ha b hb with h | h
    · exact ⟨a, ha, .refl h.mem_left, h⟩
    exact ⟨b, hb, h, .refl h.mem_left⟩) hd
  obtain ⟨x, hx, -⟩ := hd _ hP (fun _ h ↦ h) fun x hx ↦ ⟨x, hx, .refl hx⟩
  exact ⟨q, (hq x hx).mem_left, hq⟩

variable {A : CSIterSpec M (aleph2In M.carrier)} (S : System M.carrier E L)

/-- Insert small copies of the ladder forcing among stages admitting uniform filter
extensions. The initial model for fusion is chosen at a height outside `E`. -/
theorem System.fusion (hA : CHStages A) (hGCH : GCHIn M.carrier)
    (hSm : (full A).P ⊆ PartitionForcing.Small M.carrier)
    (hT : IsStationaryIn M.carrier T) (hTE : ∀ δ ∈ T, δ ∉ E)
    (ht : TopName A (ZFSet.prod (aleph2In M.carrier) {o}))
    (hs : ∀ {u}, TopName A u → ∀ i (hi : i ∈ aleph2In M.carrier),
      SameStage A S.smallSpec i ∨
      ((∀ G (hG : IsGeneric (before A hi) G), ChainMasters ((csIterStageQ M A hi).eval hG)) ∧
        ∀ θ K, ExtendsAt A u θ K hi)) :
    ∃ u, FusionIter A u := by
  let I := ladderIterand S.param_mem ⟨E, L, rfl⟩
  obtain ⟨u, hu, hm⟩ := I.table ht
  have step (i) (hi : i ∈ aleph2In M.carrier) :
      (∀ G (hG : IsGeneric (before A hi) G), ChainMastersWith ((csIterStageQ M A hi).eval hG)
        (StageParameters (before A hi) u i G)) ∧
      ∀ θ K, Model.height M.carrier K ∈ T → ExtendsAt A u θ K hi := by
    rcases hs hu i hi with h | h
    · have h1 (G) (hG : IsGeneric (before A hi) G) := aleph1_stage hA.proper _ hG
      have hv {G} (hG : IsGeneric (before A hi) G) : System (M.extend _ hG).carrier E L :=
        S.up (subset_genericExtension _ hG.one_mem) (h1 G hG)
      have hp {G} (hG : IsGeneric (before A hi) G) (K)
          (hk : StageParameters (before A hi) u i G K) :
          let N := (M.extend _ hG).carrier
          let Q := ladderPoset N (param (aleph1In N) E L)
          Q.P ∈ K ∧ Q.le ∈ K := by
        dsimp only
        rw [h1]
        exact hm i hi G hG K hk
      refine ⟨fun G hG ↦ ?_, fun θ K hk ↦ .inl (ExtendsFiltersWith.single ?_)⟩
      · obtain ⟨_, H⟩ := S.isCopy_of_smallSpec hA hGCH hSm h hi hG
        exact H.chainMastersWith (hv hG).chainProper.masters (hp hG)
      refine extendsFiltersAt hu hi hA.proper (fun K ↦ Model.height M.carrier K ∈ T) hk ?_
      refine Closed.commonOfBounds (B := fun K ↦ Model.height M.carrier K ∈ T ∧ u ∈ K ∧ i ∈ K)
        h1 ?_ Eq
      intro C θ K hK hB G hG hg hP hL
      have hK' := PointProduct.Single.lift_model hB hG hg (h1 G hG)
      obtain ⟨q, hq, hgen⟩ := hg
      have he := height_genericSubmodel hB.model hB.pow hB.P_mem hB.le_mem hB.one_mem
        hgen hG hq (h1 G hG)
      obtain ⟨hP', hL'⟩ := hp hG (genericSubmodel _ K G) fun τ hn hm ↦
        (mem_genericSubmodel_iff _ hG.one_mem).mpr
          ⟨τ, hm _ _ hB.model hK.2.1 hK.2.2, hn, rfl⟩
      obtain ⟨_, H⟩ := S.isCopy_of_smallSpec hA hGCH hSm h hi hG
      exact H.boundsAt hK' hP hL hP' hL'
        ((hv hG).boundsAt hK' (he.symm ▸ hTE _ hK.1) hP')
    exact ⟨fun G hG ↦ ChainMasters.withParams (h.1 G hG), fun θ K _ ↦ h.2 θ K⟩
  refine ⟨u, ⟨hu, hA.proper, fun i hi ↦ (step i hi).1⟩, fun l hl ↦ ?_⟩
  obtain ⟨θ, K, hK, hk, hm⟩ := exists_model_height_list hT l hl
  exact ⟨θ, K, hK, hm, fun i hi ↦ (step i hi).2 θ K hk⟩

end LadderPoset

end TopologyByExample.Forcing
