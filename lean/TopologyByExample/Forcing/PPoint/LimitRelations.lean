/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitCandidate

/-!
# The ground relations used in the diagonal choice

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {W D : ZFSet.{u}}

/-- Substitute a difference of parameters for the first variable. -/
theorem def_sdiff {R : (ℕ → ZFSet.{u}) → Prop} (hR : DefinablePred V R) (a b : ℕ) :
    DefinablePred V (fun ρ ↦ R (envCons (ρ a \ ρ b) ρ)) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  have hd : DefinablePred V (fun ρ ↦ ρ 0 = ρ (a+1) \ ρ (b+1)) := by
    have hm := (Delta0Pred.mem he 0 (a+2)).and (Delta0Pred.mem he 0 (b+2)).not
    refine ((Delta0Pred.ball ht 0 hm).and (Delta0Pred.ball ht (a+1)
      (hm.imp (Delta0Pred.mem he 0 1)))).toDefinable.of_iff fun ρ _ ↦ ?_
    simp only [envCons_succ, envCons_zero]
    constructor
    · rintro ⟨h₁, h₂⟩
      ext i
      rw [ZFSet.mem_sdiff]
      exact ⟨h₁ i, fun h ↦ h₂ i h.1 h⟩
    intro h
    rw [h]
    exact ⟨fun _ hi ↦ ZFSet.mem_sdiff.mp hi, fun _ _ hi ↦ ZFSet.mem_sdiff.mpr hi⟩
  refine (DefinablePred.ex (hd.and hR)).of_iff fun ρ hρ ↦ ?_
  simp only [envCons_succ, envCons_zero]
  exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
    fun h ↦ ⟨_, TransitiveModel.sdiff_mem (hρ a) (hρ b), rfl, h⟩⟩

theorem def_candidate (Q : ForcingPoset V) (hD : D ∈ V) :
    DefinablePred V (fun ρ ↦ Candidate Q D (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6)) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  exact (Q.delta0_le 6 2).toDefinable.and
    (((definable_le_res Q).reindex (fun | 0 => 3 | 1 => 6 | _ => 0)).and
      ((Delta0Pred.ball ht 4 (Delta0Pred.pair_mem_const ht he hD 7 0)).toDefinable.and
        ((definable_app Q hD).reindex (fun | 0 => 1 | 1 => 6 | _ => 5))))

theorem def_possible (Q : ForcingPoset V) (hD : D ∈ V) :
    Definable3 V (Possible Q D) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  exact (Delta0Pred.bex_const ht Q.P_mem ((Q.delta0_le 0 1).and
    ((Q.delta0_le 0 2).and
      (Delta0Pred.ball ht 3 (Delta0Pred.pair_mem_const ht he hD 1 0))))).toDefinable

theorem def_ready (Q : ForcingPoset V) (hw : W ∈ V) (hD : D ∈ V) :
    DefinablePred V (fun ρ ↦ Ready Q W D (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  exact DefinablePred.ball_const ht hw ((Delta0Pred.subset ht he 0 5).toDefinable.imp
    (((def_possible Q hD).reindex (fun | 0 => 3 | 1 => 4 | _ => 0)).imp
      (DefinablePred.bex_const ht Q.P_mem ((def_candidate Q hD).reindex
        (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 1 | 5 => 7 | _ => 0)))))

/-- There is a large enough cutoff m for which the tail of Y works
simultaneously for all possible patterns below m. -/
def Cutoff (Q : ForcingPoset V) (W D k l r t Y n : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega, n ⊆ m ∧ Ready Q W D k l r t m (Y \ m)

/-- The arbitrarily large cutoff property holds densely at the prefix u. -/
def CofinalCuts (Q : ForcingPoset V) (W D k l r u Y : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ v ∈ Q.P, v = restrict v k → Q.Le v u →
    ∃ t ∈ Q.P, t = restrict t k ∧ Q.Le t v ∧ Cutoff Q W D k l r t Y n

theorem def_cutoff (Q : ForcingPoset V) (hw : W ∈ V) (hD : D ∈ V) :
    DefinablePred V (fun ρ ↦ Cutoff Q W D (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  exact DefinablePred.bex_const ht TransitiveModel.omega_mem
    ((Delta0Pred.subset ht he 6 0).toDefinable.and
      (def_sdiff ((def_ready Q hw hD).reindex
        (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 1 | _ => 0)) 5 0))

theorem def_cofinal (Q : ForcingPoset V) (hw : W ∈ V) (hD : D ∈ V) :
    DefinablePred V (fun ρ ↦ CofinalCuts Q W D (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  have hres (i j) := (Delta0Pred.isRestrict ht he i j i).toDefinable
  exact DefinablePred.ball_const ht TransitiveModel.omega_mem
    (DefinablePred.ball_const ht Q.P_mem ((hres 0 2).imp ((Q.delta0_le 0 5).toDefinable.imp
      (DefinablePred.bex_const ht Q.P_mem ((hres 0 3).and
        ((Q.delta0_le 0 1).toDefinable.and ((def_cutoff Q hw hD).reindex
          (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 0 | 4 => 7 | _ => 2))))))))

end TopologyByExample.Forcing.PPointLimit
