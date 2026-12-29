/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Shrink
public import TopologyByExample.Theorems.FixedPointSweep.RuleInverse
import Mathlib.Tactic.Linarith

/-!
# Removing all encounters with one rectangle

The only encounters to be removed are at distinct times.
During induction a new correction is chosen to fix all previously
excluded points. The inverse is then applied to the output of the
sweep, which preserves both end collars.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}
variable {O : Set (E m)} {a : ℝ} {u : E m ≃ₜ E m}

theorem shrink_all (hb : B.dim < m) {W : Set (E m)} (hW : W.Finite)
    (hi : InjOn Prod.snd W) (ho : IsOpen O) (hs : ∀ w ∈ W, B.target ×ˢ {w.2} ⊆ O) :
    ∃ u : E m ≃ₜ E m, Squeeze B O u ∧ ∀ z, z.1 ∈ B.target → u z ∉ W := by
  induction W, hW using Set.Finite.induction_on with
  | empty => exact ⟨_, Squeeze.refl B O, fun _ _ ↦ notMem_empty _⟩
  | @insert w W hn hf ih =>
    have hsub : W ⊆ insert w W := subset_insert _ _
    obtain ⟨v, hv, hav⟩ := ih (hi.mono hsub) (fun z hz ↦ hs z (hsub hz))
    have h : B.target ×ˢ {w.2} ⊆ O \ W := by
      intro z hz
      refine ⟨hs w (mem_insert _ _) hz, fun hw ↦ hn ?_⟩
      have e : z = w := hi (hsub hw) (mem_insert _ _) hz.2
      rwa [← e]
    obtain ⟨u, hu, hau⟩ := shrink hb w (ho.sdiff hf.isClosed) h
    have hu' : Squeeze B O u :=
      { hu with outside := fun z hz ↦ hu.outside z fun e ↦ hz e.1 }
    refine ⟨v.trans u, hv.trans hu', fun z hz hw ↦ ?_⟩
    rcases mem_insert_iff.mp hw with hw | hw
    · exact hau _ (hv.target _ hz) hw
    · change u (v z) ∈ W at hw
      have e := u.injective (hu.outside (u (v z)) (fun h ↦ h.2 hw))
      exact hav _ hz (e ▸ hw)

theorem Squeeze.route (hu : Squeeze B O u) (R : Route m δ)
    (ha : 0 < a) (ho : ∀ z ∈ O, ‖z.1‖ < 1 / 2 ∧ a < z.2 ∧ z.2 < 1 - a) :
    ∃ S : Route m δ, ∀ z, S.e.symm z = R.e.symm (u z) := by
  let e := R.e.trans u.symm
  have eq (z) (h : R.e z ∉ O) : e z = R.e z := by
    apply u.injective
    rw [hu.outside _ h]
    exact u.apply_symm_apply _
  have ht (z) (h : z.2 ≤ a ∨ 1 - a ≤ z.2) : e z = R.e z := by
    apply eq
    intro hz
    obtain ⟨_, h₁, h₂⟩ := ho _ hz
    rw [R.level] at h₁ h₂
    exact h.elim h₁.not_ge h₂.not_ge
  obtain ⟨b, hb, hl, hr⟩ := R.ends
  refine ⟨⟨e, ?_, hu.rules.symm.after R.rules, ?_, ?_, ?_, ?_⟩, fun _ ↦ rfl⟩
  · intro z
    exact (hu.level (e z)).symm.trans ((congrArg Prod.snd
      (u.apply_symm_apply (R.e z))).trans (R.level z))
  · intro z hz
    exact (eq _ (by rw [R.outside _ hz]; exact fun h ↦ hz.not_gt (ho _ h).1)).trans
      (R.outside _ hz)
  · refine ⟨min a b, lt_min ha hb, fun x t h ↦ ?_, fun x t h ↦ ?_⟩
    · rw [ht (x, t) (.inl (le_min_iff.mp h).1), ht (x, 0) (.inl ha.le)]
      exact hl _ _ (le_min_iff.mp h).2
    · have h' := min_le_left a b
      have h'' := min_le_right a b
      rw [ht (x, t) (.inr (show 1 - a ≤ t by linarith)),
        ht (x, 1) (.inr (sub_le_self _ ha.le))]
      exact hr _ _ (by linarith)
  · intro x
    rw [ht (x, 0) (.inl ha.le)]
    exact R.start _
  · intro x hx
    rw [ht (x, 1) (.inr (sub_le_self _ ha.le))]
    exact R.finish _ hx

end TopologyByExample.FixedPointIndex.Sweep
