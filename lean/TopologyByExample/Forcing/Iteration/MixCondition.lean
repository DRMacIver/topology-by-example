/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.MixFunction

/-!
# The mixed function is an iteration condition

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CSIterMix

open CSIter (restrict_self)

variable {M : CTM.{u}} {κ δ β r A f q : ZFSet.{u}} {S : CSIterSpec M κ}
  {hδ : δ ∈ insert κ κ} {hβ : β ∈ insert κ κ}
  (H : Data S hδ hβ r A f) (Q : Selected S δ β r A f q)

include H Q

private theorem Data.entry {ξ : ZFSet.{u}} (hξ : ξ ∈ κ)
    (hξq : ξ ∈ dom q)
    (hresP : restrict q ξ ∈
      (csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)).P) :
    let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)
    let B := csIterStageQ M S hξ
    apply q ξ ∈ B.B ∧ ForcesMem P (restrict q ξ) (apply q ξ) B.qP := by
  by_cases hd : ξ ∈ δ
  · have hξr : ξ ∈ dom r := by
      rw [← Q.res, dom_restrict]
      exact ZFSet.mem_inter.mpr ⟨hξq, hd⟩
    have h := ((mem_csIterP S hδ).mp H.hr).2.2.2.2 ξ hd hξr
    rw [← Q.res, apply_restrict Q.func hξq hd,
      restrict_restrict_of_subset ((csIter_isOrdinal S hδ).isTransitive _ hd)] at h
    exact h
  have hx := (mixed_iff S hξ).mp (Q.mixed ξ hξq hd)
  exact ⟨hx.1, (hx.2 _ hresP).1⟩

/-- The internal mixture satisfies all stage requirements. -/
theorem Data.valid : q ∈ (csIterPoset M S hβ).P := by
  have hpref (γ : ZFSet.{u}) (hγ : γ ∈ insert κ κ) :
      restrict q γ ∈ (csIterPoset M S hγ).P := by
    induction γ using ZFSet.inductionOn with
    | h γ ih =>
      have hM := restrict_mem Q.mem (csIter_mem_M S hγ)
      have hsub : dom (restrict q γ) ⊆ dom q := by
        rw [dom_restrict]
        exact fun _ h => (ZFSet.mem_inter.mp h).1
      have hγsub : dom (restrict q γ) ⊆ γ := by
        rw [dom_restrict]
        exact fun _ h => (ZFSet.mem_inter.mp h).2
      refine (mem_csIterP S hγ).mpr ⟨hM, isFunction_restrict Q.func, hγsub,
        isCountableIn_of_subset (dom_mem hM) (dom_mem Q.mem) hsub Q.cnt, fun ξ hξγ hx => ?_⟩
      have hξ := csIter_subset_kappa S hγ hξγ
      rw [apply_restrict Q.func (hsub hx) hξγ,
        restrict_restrict_of_subset ((csIter_isOrdinal S hγ).isTransitive _ hξγ)]
      exact H.entry Q hξ (hsub hx) (ih ξ hξγ (ZFSet.mem_insert_of_mem _ hξ))
  simpa only [restrict_self Q.func Q.sub] using hpref β hβ

end TopologyByExample.Forcing.CSIterMix
