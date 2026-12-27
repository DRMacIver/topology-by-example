/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# Combining partial prescriptions of names for a forced poset

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CSIterMix

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

theorem meets {D : ZFSet.{u}} (hD : D ∈ M.carrier) (ha : P.IsAntichain D)
    (hd : IsPredenseBelow P D P.one) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ∃ a ∈ D, a ∈ G := by
  let E := ZFSet.sep (fun w => ∃ a ∈ D, P.Le w a) P.P
  have hEM : E ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const M.model.trans hD (P.delta0_le 1 0)).toDefinable.of_iff
      fun _ _ => Iff.rfl) P.P_mem
  have hed : P.IsDenseBelow P.one E := fun u _ hu => by
    obtain ⟨a, ha, w, hw, hwu, hwa⟩ := hd u hu
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, a, ha, hwa⟩, hwu⟩
  obtain ⟨w, hwG, hwE, _⟩ := hG.meets_denseBelow hG.one_mem hEM hed
  obtain ⟨_, a, haD, hwa⟩ := ZFSet.mem_sep.mp hwE
  exact ⟨a, haD, hG.upward hwG (ha.1 haD) hwa⟩

/-- Choose a name forced everywhere to be in the iterand, agreeing with each
prescribed name where that name belongs to the iterand on its branch. -/
theorem name (Q : ForcedPosetData M P) {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (ha : P.IsAntichain A) {pick : ZFSet.{u} → ZFSet.{u} → Prop}
    (hpick : Definable2 M.carrier pick)
    (huniq : ∀ a ∈ A, ∀ σ τ, pick a σ → pick a τ → σ = τ) :
    ∃ τ ∈ Q.B, ForcesMem P P.one τ Q.qP ∧
      ∀ a ∈ A, ∀ σ ∈ Q.B, pick a σ → ∀ w ∈ P.P, P.Le w a →
        ForcesMem P w σ Q.qP → ForcesEq P w τ σ := by
  have ht := M.model.trans
  have hn := TransitiveModel.nonempty (M := M.carrier)
  let Φ (s τ : ZFSet.{u}) := ForcesMem P s τ Q.qP ∧
    ∀ a ∈ A, ∀ σ ∈ Q.B, pick a σ → ∀ w ∈ P.P, P.Le w s → P.Le w a →
      ForcesMem P w σ Q.qP → τ = σ
  have hΦ : Definable2 M.carrier Φ := by
    have hm (i j : ℕ) := ((definable3_forcesMem P).reindex
      (fun | 0 => i + 1 | 1 => j + 1 | _ => 0)).spec Q.Q_P_mem
    have h := (hm 0 1).and (DefinablePred.ball_const ht hA
      (DefinablePred.ball_const ht Q.B_mem ((hpick.reindex (fun | 0 => 1 | _ => 0)).imp
        (DefinablePred.ball_const ht P.P_mem ((P.delta0_le 0 3).toDefinable.imp
          ((P.delta0_le 0 2).toDefinable.imp ((hm 0 1).imp (DefinablePred.eq hn 4 1))))))))
    exact h.of_iff fun _ _ => by
      simp only [Φ, Function.comp_apply, envCons_zero, envCons_succ]
  have hd (s) (hs : s ∈ P.P) (_ : P.Le s P.one) :
      ∃ w ∈ P.P, P.Le w s ∧ ∃ τ ∈ Q.B, Φ w τ := by
    by_cases h : ∃ a ∈ A, ∃ σ ∈ Q.B, pick a σ ∧ ∃ w ∈ P.P,
        P.Le w s ∧ P.Le w a ∧ ForcesMem P w σ Q.qP
    · obtain ⟨a, haA, σ, hσ, hp, w, hw, hws, hwa, hm⟩ := h
      refine ⟨w, hw, hws, σ, hσ, hm, fun b hb τ _ hτ v hv hvw hvb _ => ?_⟩
      have e : a = b := by
        by_contra ne
        exact ha.2 a haA b hb ne ⟨v, hv, hvw.trans hwa, hvb⟩
      exact huniq a haA σ τ hp (e ▸ hτ)
    refine ⟨s, hs, .refl hs, Q.qOne, Q.Q_one_mem_B, ?_, fun a ha σ hσ hp w hw hws hwa hm =>
      (h ⟨a, ha, σ, hσ, hp, w, hw, hws, hwa, hm⟩).elim⟩
    refine (forcesMem_iff_forall_generic M P hs Q.Q_one_mem Q.Q_P_mem
      Q.Q_one_name Q.Q_P_name).mpr fun G hG _ => ?_
    rw [← Q.eval_one hG, ← Q.eval_P hG]
    exact (Q.eval hG).one_mem_P
  obtain ⟨D, μ, hD, haD, hspec, hpred, hμ, hN⟩ :=
    mixName_exists M P P.one_mem_P Q.B_mem Q.B_names hΦ hd
  have hval {G} (hG : IsGeneric P G) :
      ∃ d ∈ G, ∃ σ ∈ Q.B, Φ d σ ∧ val G μ = val G σ := by
    obtain ⟨d, hd, hdG⟩ := meets hD haD hpred hG
    obtain ⟨_, σ, hσ, hΦσ, he⟩ := hspec d hd
    exact ⟨d, hdG, σ, hσ, hΦσ, (truth_eq hG hμ (ht Q.B_mem hσ) hN
      (Q.B_names σ hσ)).mpr ⟨d, hdG, he⟩⟩
  have hmem : ForcesMem P P.one μ Q.qP := by
    refine (forcesMem_iff_forall_generic M P P.one_mem_P hμ Q.Q_P_mem hN Q.Q_P_name).mpr
      fun G hG _ => ?_
    obtain ⟨d, hd, σ, hσ, h, he⟩ := hval hG
    rw [he]
    exact (truth_mem hG (ht Q.B_mem hσ) Q.Q_P_mem (Q.B_names σ hσ) Q.Q_P_name).mpr
      ⟨d, hd, h.1⟩
  obtain ⟨τ, hτ, he⟩ := Q.B_full _ P.one_mem_P μ hμ hN hmem
  have hτM := ht Q.B_mem hτ
  have hτN := Q.B_names τ hτ
  have eqμ {G} (hG : IsGeneric P G) : val G τ = val G μ :=
    (truth_eq hG hτM hμ hτN hN).mpr ⟨_, hG.one_mem, he⟩
  refine ⟨τ, hτ, ?_, fun a ha σ hσ hp w hw hwa hm => ?_⟩
  · refine (forcesMem_iff_forall_generic M P P.one_mem_P hτM Q.Q_P_mem hτN Q.Q_P_name).mpr
      fun G hG _ => ?_
    rw [eqμ hG]
    exact (truth_mem hG hμ Q.Q_P_mem hN Q.Q_P_name).mpr ⟨_, hG.one_mem, hmem⟩
  refine (forcesEq_iff_forall_generic M P hw hτM (ht Q.B_mem hσ) hτN
    (Q.B_names _ hσ)).mpr fun G hG hwG => ?_
  obtain ⟨d, hd, π, _, h, e⟩ := hval hG
  obtain ⟨v, hv, hvd, hvw⟩ := hG.directed hd hwG
  rw [eqμ hG, e, h.2 a ha σ hσ hp v (hG.subset hv) hvd (hvw.trans hwa) (hm.mono hvw)]

end CSIterMix

end TopologyByExample.Forcing
