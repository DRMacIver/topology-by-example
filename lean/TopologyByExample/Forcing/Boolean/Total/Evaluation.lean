/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Reading
public import TopologyByExample.Forcing.Boolean.Total.Selector

/-!
# Total labels cover the whole second stage

Evaluation of total labels is surjective for every first generic. In the
ground every condition is equivalent to a pair with a total label, keeping
its first coordinate unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  {p q σ τ : ZFSet.{u}} {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- Evaluate a total label in the first extension. -/
def evalLabel (G : Set ZFSet.{u}) (x : D.totalLabels.Label) : ZFSet.{u} :=
  val G (D.totalLabels.val x)

theorem evalLabel_mem (x : D.totalLabels.Label) : D.evalLabel G x ∈ (D.eval hG).P :=
  TwoStep.eval_mem hG (D.pair_of_total P.one_mem_P (D.totalLabels.val_mem x)) hG.one_mem

theorem evalLabel_zero : D.evalLabel G 0 = (D.eval hG).one := (D.eval_one hG).symm

theorem evalLabel_surjective (hq : q ∈ (D.eval hG).P) :
    ∃ x : D.totalLabels.Label, D.evalLabel G x = q := by
  obtain ⟨p, -, σ, hs, rfl⟩ := TwoStep.exists_pair_of_eval_mem hG hq
  obtain ⟨τ, ht, he⟩ := D.exists_total_reading (mem_twoStepP.mp hs).2.1
  exact ⟨⟨τ, ht⟩, he G hG hq⟩

theorem pair_le_of_eval (hs : ZFSet.pair p σ ∈ twoStepP M P D)
    (ht : ZFSet.pair p τ ∈ twoStepP M P D)
    (h : ∀ G (hG : IsGeneric P G), p ∈ G → (D.eval hG).Le (val G σ) (val G τ)) :
    (twoStepPoset M P D).Le (ZFSet.pair p σ) (ZFSet.pair p τ) := by
  obtain ⟨hp, hσ, -⟩ := mem_twoStepP.mp hs
  have hτ := (mem_twoStepP.mp ht).2.1
  refine twoStepPoset_le_iff.mpr ⟨hs, ht, .refl hp, (forcesMem_iff_forall_generic M P hp
    (opairName_mem P.one_mem (trans D.B_mem hσ) (trans D.B_mem hτ)) D.Q_le_mem
    (isName_opairName P.one_mem_P (D.B_names _ hσ) (D.B_names _ hτ)) D.Q_le_name).mpr
      fun G hg hpg ↦ ?_⟩
  rw [val_opairName hg.one_mem, ← D.eval_le hg]
  exact h G hg hpg

/-- Simultaneous replacement by a total label gives an equivalent pair at every prefix. -/
theorem totalizer_equivalent (hs : ZFSet.pair p σ ∈ twoStepP M P D) :
    (twoStepPoset M P D).Le (ZFSet.pair p (apply D.totalizer σ)) (ZFSet.pair p σ) ∧
      (twoStepPoset M P D).Le (ZFSet.pair p σ) (ZFSet.pair p (apply D.totalizer σ)) := by
  obtain ⟨hp, hσ, -⟩ := mem_twoStepP.mp hs
  have ht := D.pair_of_total hp (D.totalizer_apply hσ)
  refine ⟨D.pair_le_of_eval ht hs (fun G hg hpg ↦ ?_),
    D.pair_le_of_eval hs ht (fun G hg hpg ↦ ?_)⟩
  · have hv := TwoStep.eval_mem hg hs hpg
    rw [D.val_totalizer hσ hg hv]
    exact .refl hv
  · have hv := TwoStep.eval_mem hg hs hpg
    rw [D.val_totalizer hσ hg hv]
    exact .refl hv

theorem total_equivalent (hs : ZFSet.pair p σ ∈ twoStepP M P D) :
    ∃ τ ∈ D.totalLabels.X,
      (twoStepPoset M P D).Le (ZFSet.pair p τ) (ZFSet.pair p σ) ∧
      (twoStepPoset M P D).Le (ZFSet.pair p σ) (ZFSet.pair p τ) :=
  ⟨_, D.totalizer_apply (mem_twoStepP.mp hs).2.1, D.totalizer_equivalent hs⟩

end TopologyByExample.Forcing.ForcedPosetData
