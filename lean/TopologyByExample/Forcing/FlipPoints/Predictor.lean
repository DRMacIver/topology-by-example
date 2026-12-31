/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FlipPoints.Bounds
public import TopologyByExample.Forcing.CoinChains.Read

/-!
# A single condition witnessing a prediction

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FlipPoints

open TransitiveModel PPointLimit NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {K θ p q r : ZFSet.{u}}

open CoherentNormality

variable {E Q A ρ η : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

/-- The prediction by the two functions is correct at every relevant
closure point. -/
@[expose] def Predicts (w E Q A ρ η : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop :=
  ZFSet.IsFunc w w (val G ρ) ∧ ZFSet.IsFunc w w (val G η) ∧
    ¬ FailsBelow w ZFSet.omega (val G E) (val G Q) (val G A) (val G ρ) (val G η)

/-- Fix two names for a putative prediction. A single condition
settles its bounded assertion. -/
theorem prediction (hm : HasMasters P) (hG : IsGeneric P G) (hn : Names P E Q A)
    (hr : ρ ∈ M.carrier) (hrn : IsName P.P ρ) (hh : η ∈ M.carrier) (hhn : IsName P.P η)
    (h : Predicts W E Q A ρ η G) :
    ∃ p ∈ G, ∀ J, IsGeneric P J → p ∈ J → Predicts W E Q A ρ η J := by
  let l := [check P.one W, check P.one ZFSet.omega, E, Q, A, ρ, η]
  have hl : ∀ x ∈ l, x ∈ M.carrier := by
    simp [l, check_mem P.one_mem aleph1In_mem, check_mem P.one_mem omega_mem,
      hn.em, hn.qm, hn.am, hr, hh]
  have hnl : ∀ x ∈ l, IsName P.P x := by
    simp [l, isName_check P.one_mem_P, hn.en, hn.qn, hn.an, hrn, hhn]
  obtain ⟨θ, K, hK, hk⟩ := TreePoset.exists_model_list (V := M.carrier)
    (P.P :: P.le :: powersetIn M.carrier P.P :: l) (by
      simpa only [List.mem_cons, forall_eq_or_imp, P.P_mem, P.le_mem, powersetIn_mem P.P_mem,
        true_and] using hl)
  obtain ⟨p, hp, hmeet⟩ := exists_meets hm hG hK.elem.1 hK.elem.2.1
  refine ⟨p, hp, fun J hJ hpJ ↦ ?_⟩
  have hd := hmeet.common hG hJ hp hpJ
  have ht := transfer hK (hk _ (by simp)) (hk _ (by simp)) (hK.hered (hk _ (by simp)))
    hG hJ hd ((PureDelta0.isFunc 0 0 5).and ((PureDelta0.isFunc 0 0 6).and
      (failsBelow_def 0 1 2 3 4 5 6).not)) l (fun x hx ↦ hk x (by simp [hx])) hnl
  simp only [l, List.map_cons, val_check hG.one_mem, val_check hJ.one_mem] at ht
  exact ht.mp h

end TopologyByExample.Forcing.FlipPoints
