/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Total
public import TopologyByExample.Forcing.Boolean.Total.Table

/-!
# The map replacing partial names by total labels

Its graph in the ground keeps the first coordinate and applies the same
selector to the second coordinate at every prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  {s t p σ : ZFSet.{u}}

/-- Replace the second coordinate by the chosen total label. -/
def totalGraph : ZFSet.{u} :=
  ZFSet.pairSep (fun s t ↦ ∃ p ∈ P.P, ∃ σ ∈ D.B, ∃ τ ∈ D.totalLabels.X,
    s = ZFSet.pair p σ ∧ t = ZFSet.pair p τ ∧ ZFSet.pair σ τ ∈ D.totalizer)
    (twoStepPoset M P D).P D.booleanStage.total.P

theorem totalGraph_mem : D.totalGraph ∈ M.carrier := by
  have hd : Definable2 M.carrier (fun s t ↦ ∃ p ∈ P.P, ∃ σ ∈ D.B, ∃ τ ∈ D.totalLabels.X,
      s = ZFSet.pair p σ ∧ t = ZFSet.pair p τ ∧ ZFSet.pair σ τ ∈ D.totalizer) :=
    (Delta0Pred.bex_const trans P.P_mem (Delta0Pred.bex_const trans D.B_mem
      (Delta0Pred.bex_const trans D.totalLabels.mem ((Delta0Pred.isPair trans nonempty 2 1 3).and
        ((Delta0Pred.isPair trans nonempty 2 0 4).and
          (Delta0Pred.pair_mem_const trans nonempty D.totalizer_mem 1 0)))))).toDefinable
  exact pairSep_mem hd (twoStepPoset M P D).P_mem D.booleanStage.total.P_mem

theorem mem_totalGraph (hs : ZFSet.pair p σ ∈ twoStepP M P D) :
    ZFSet.pair (ZFSet.pair p σ) t ∈ D.totalGraph ↔
      t = ZFSet.pair p (apply D.totalizer σ) := by
  constructor
  · intro h
    obtain ⟨s, -, t', -, he, p', -, σ', -, τ, -, rfl, rfl, hm⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    rw [apply_eq_of_mem (isFunction_of_isFunc D.totalizer_isFunc) hm]
  · rintro rfl
    obtain ⟨hp, hσ, -⟩ := mem_twoStepP.mp hs
    have ht := D.totalizer_apply hσ
    exact ZFSet.mem_pairSep.mpr ⟨_, hs, _, ZFSet.pair_mem_prod.mpr ⟨hp, ht⟩,
      rfl, p, hp, σ, hσ, _, ht, rfl, rfl, pair_apply_mem (isFunction_of_isFunc D.totalizer_isFunc)
        ((dom_eq_of_isFunc D.totalizer_isFunc).symm ▸ hσ)⟩

theorem totalGraph_isFunc :
    ZFSet.IsFunc (twoStepPoset M P D).P D.booleanStage.total.P D.totalGraph := by
  constructor
  · intro _ h
    obtain ⟨_, hs, _, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩
  · intro s hs
    obtain ⟨p, σ, rfl⟩ := TwoStep.pair_of_mem hs
    exact ⟨_, (D.mem_totalGraph hs).mpr rfl, fun _ h ↦ (D.mem_totalGraph hs).mp h⟩

theorem totalGraph_apply (hs : ZFSet.pair p σ ∈ twoStepP M P D) :
    apply D.totalGraph (ZFSet.pair p σ) = ZFSet.pair p (apply D.totalizer σ) :=
  apply_eq_of_mem (isFunction_of_isFunc D.totalGraph_isFunc) ((D.mem_totalGraph hs).mpr rfl)

theorem totalGraph_fix (hs : s ∈ D.booleanStage.total.P) : apply D.totalGraph s = s := by
  obtain ⟨p, hp, σ, hσ, rfl⟩ := ZFSet.mem_prod.mp hs
  rw [D.totalGraph_apply (D.pair_of_total hp hσ), D.totalizer_fix hσ]

theorem totalGraph_equivalent (hs : s ∈ (twoStepPoset M P D).P) :
    (twoStepPoset M P D).Le (apply D.totalGraph s) s ∧
      (twoStepPoset M P D).Le s (apply D.totalGraph s) := by
  obtain ⟨p, σ, rfl⟩ := TwoStep.pair_of_mem hs
  rw [D.totalGraph_apply hs]
  exact D.totalizer_equivalent hs

end TopologyByExample.Forcing.ForcedPosetData
