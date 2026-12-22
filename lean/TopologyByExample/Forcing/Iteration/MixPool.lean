/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.MixName
public import TopologyByExample.Forcing.Iteration.Splice
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# A uniform selection predicate for names in a countable support iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CSIterMix

variable {M : CTM.{u}} {κ : ZFSet.{u}} (S : CSIterSpec M κ)

/-- The value requested by a continuation at a coordinate in its support. -/
def Pick (f ξ a σ : ZFSet.{u}) : Prop :=
  ∃ p ∈ ran f, ZFSet.pair a p ∈ f ∧ ZFSet.pair ξ σ ∈ p

private theorem definable_pick {f : ZFSet.{u}} (hf : f ∈ M.carrier) (i j k : ℕ) :
    DefinablePred M.carrier (fun ρ => Pick f (ρ i) (ρ j) (ρ k)) := by
  have ht := M.model.trans
  have hn := TransitiveModel.nonempty (M := M.carrier)
  exact (Delta0Pred.bex_const ht (ran_mem hf)
    ((Delta0Pred.pair_mem_const ht hn hf (j + 1) 0).and
      (Delta0Pred.pair_mem ht hn (i + 1) (k + 1) 0))).toDefinable.of_iff fun _ _ => Iff.rfl

/-- The graph identifies the relevant prefix forcing. The mixed name must always
give a condition and agree with each active, valid prescription. -/
def Mixed (A f ξ τ : ZFSet.{u}) : Prop :=
  ∃ P ∈ M.carrier, ∃ le ∈ M.carrier, ∃ t ∈ M.carrier, ∃ B ∈ M.carrier, ∃ U ∈ M.carrier,
    t = ZFSet.pair P le ∧ ZFSet.pair ξ t ∈ csIterGraph M S ∧
    B = S.stageB ξ P le ∧ U = S.stageQP ξ P le ∧ τ ∈ B ∧
    ∀ w ∈ P, UniformForcesMem M.carrier P le w τ U ∧
      ∀ a ∈ A, ∀ σ ∈ B, Pick f ξ a σ → ZFSet.pair w a ∈ le →
        UniformForcesMem M.carrier P le w σ U → UniformForcesEq M.carrier P le w τ σ

/-- No uniform definability hypothesis on the stage top names is needed. -/
theorem definable_mixed {A f : ZFSet.{u}} (hA : A ∈ M.carrier) (hf : f ∈ M.carrier) :
    Definable2 M.carrier (Mixed S A f) := by
  have ht := M.model.trans
  have hn := TransitiveModel.nonempty (M := M.carrier)
  have hg := csIterGraph_mem S
  have hB := S.stageB_def.reindex (fun | 0 => 5 | 1 => 4 | 2 => 3 | _ => 1)
  have hU := S.stageQP_def.reindex (fun | 0 => 5 | 1 => 4 | 2 => 3 | _ => 0)
  have hm := (definable5_uniformForcesMem (M := M.carrier)).reindex
    (fun | 0 => 5 | 1 => 4 | 2 => 0 | 3 => 7 | _ => 1)
  have hs := (definable5_uniformForcesMem (M := M.carrier)).reindex
    (fun | 0 => 7 | 1 => 6 | 2 => 2 | 3 => 0 | _ => 3)
  have he := (definable5_uniformForcesEq (M := M.carrier)).reindex
    (fun | 0 => 7 | 1 => 6 | 2 => 2 | 3 => 9 | _ => 0)
  have hall := DefinablePred.ball ht 4 (hm.and (DefinablePred.ball_const ht hA
    (DefinablePred.ball ht 3 ((definable_pick hf 8 1 0).imp
      ((Delta0Pred.pair_mem ht hn 2 1 6).toDefinable.imp (hs.imp he))))))
  have h := (Delta0Pred.isPair ht hn 4 3 2).toDefinable.and
    ((Delta0Pred.pair_mem_const ht hn hg 5 2).toDefinable.and
      (hB.and (hU.and ((Delta0Pred.mem hn 6 1).toDefinable.and hall))))
  exact (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
    (DefinablePred.ex (DefinablePred.ex h))))).of_iff fun _ _ => by
      simp only [Mixed, Function.comp_apply, envCons_zero, envCons_succ]

/-- Interpret the uniform predicate at the actual stage. -/
theorem mixed_iff {A f ξ τ : ZFSet.{u}} (hξ : ξ ∈ κ) :
    let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)
    let Q := csIterStageQ M S hξ
    Mixed S A f ξ τ ↔ τ ∈ Q.B ∧ ∀ w ∈ P.P, ForcesMem P w τ Q.qP ∧
      ∀ a ∈ A, ∀ σ ∈ Q.B, Pick f ξ a σ → P.Le w a →
        ForcesMem P w σ Q.qP → ForcesEq P w τ σ := by
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)
  let Q := csIterStageQ M S hξ
  have ht := M.model.trans
  have hm (w) (hw : w ∈ P.P) (σ) (hσ : σ ∈ Q.B) :=
    uniformForcesMem_iff_forcesMem P (ht P.P_mem hw) (ht Q.B_mem hσ) Q.Q_P_mem
  have he (w) (hw : w ∈ P.P) (σ) (hσ : σ ∈ Q.B) (hτ : τ ∈ Q.B) :=
    uniformForcesEq_iff_forcesEq P (ht P.P_mem hw) (ht Q.B_mem hτ) (ht Q.B_mem hσ)
  dsimp only
  constructor
  · rintro ⟨Y, _, le, _, t, _, B, _, U, _, rfl, hpair, rfl, rfl, hτ, hall⟩
    obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter S).mp hpair
    rw [← csIterStageQ_B S hξ] at hτ hall
    rw [← csIterStageQ_QP S hξ] at hall
    exact ⟨hτ, fun w hw => ⟨(hm w hw τ hτ).mp (hall w hw).1, fun a ha σ hσ hp hw' hs =>
      (he w hw σ hσ hτ).mp ((hall w hw).2 a ha σ hσ hp hw' ((hm w hw σ hσ).mpr hs))⟩⟩
  · rintro ⟨hτ, hall⟩
    exact ⟨P.P, P.P_mem, P.le, P.le_mem, _, TransitiveModel.pair_mem P.P_mem P.le_mem,
      Q.B, Q.B_mem, Q.qP, Q.Q_P_mem, rfl, (pair_mem_wfRecGraph_csIter S).mpr
        ⟨ZFSet.mem_insert_of_mem _ hξ, rfl, rfl⟩, csIterStageQ_B S hξ, csIterStageQ_QP S hξ,
      hτ, fun w hw => ⟨(hm w hw τ hτ).mpr (hall w hw).1, fun a ha σ hσ hp hw' hs =>
        (he w hw σ hσ hτ).mpr ((hall w hw).2 a ha σ hσ hp hw' ((hm w hw σ hσ).mp hs))⟩⟩

/-- Each coordinate above the initial segment admits a suitable name. -/
theorem exists_mixed {δ β A f ξ : ZFSet.{u}} (hδ : δ ∈ insert κ κ) (hβ : β ∈ insert κ κ)
    (hA : A ∈ M.carrier) (ha : (csIterPoset M S hδ).IsAntichain A)
    (hf : f ∈ M.carrier) (hfun : ZFSet.IsFunc A (csIterPoset M S hβ).P f)
    (hξ : ξ ∈ κ) (hne : ξ ∉ δ) :
    ∃ τ ∈ M.carrier, Mixed S A f ξ τ := by
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)
  let Q := csIterStageQ M S hξ
  have haP := CSIter.antichain_mono S hδ (ZFSet.mem_insert_of_mem _ hξ)
    (CSIter.ordinal_subset S hδ hξ hne) ha
  have hdef : Definable2 M.carrier (Pick f ξ) :=
    ((definable_pick hf 0 1 2).spec (M.model.trans S.κ_mem hξ)).of_iff fun _ _ => Iff.rfl
  have hu (a) (_ : a ∈ A) (σ τ) (hs : Pick f ξ a σ) (ht : Pick f ξ a τ) : σ = τ := by
    obtain ⟨p, _, hp, hσ⟩ := hs
    obtain ⟨q, _, hq, hτ⟩ := ht
    obtain rfl := (isFunction_of_isFunc hfun).2 a p q hp hq
    have hpP := (ZFSet.pair_mem_prod.mp (hfun.1 hp)).2
    exact ((mem_csIterP S hβ).mp hpP).2.1.2 _ _ _ hσ hτ
  obtain ⟨τ, hτ, hm, he⟩ := name Q hA haP hdef hu
  exact ⟨τ, M.model.trans Q.B_mem hτ, (mixed_iff S hξ).mpr ⟨hτ, fun w hw =>
    ⟨hm.mono (ForcingPoset.le_one' hw), fun a ha σ hσ hp => he a ha σ hσ hp w hw⟩⟩⟩

end CSIterMix

end TopologyByExample.Forcing
