/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Transfer
import Mathlib.Tactic.TypeStar

/-!
# Descending one sheet constraint

The transfer has no zero if the function being transferred has none.
It preserves any value which depends only on the original point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval
open UniversalHI

namespace Fold

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X] [SecondCountableTopology X]

variable {n : ℕ} {h : Box X → ℂ}

theorem transfer_ne (hn : ∀ z ∈ stage (n + 1), h z ≠ 0) :
    ∀ z ∈ stage n, transfer n h z ≠ 0 := by
  intro z hz
  rcases le_or_gt (score n z) (-3) with h₀ | h₀
  · rw [transfer_left hn (show z ∈ region n (Iic (-3)) from ⟨hz, h₀⟩)]
    exact hn _ (region_zero n ⟨hz, h₀.trans (by norm_num)⟩)
  rcases le_total (score n z) 3 with h₁ | h₁
  · rw [transfer_middle (show z ∈ region n (Icc (-3) 3) from ⟨hz, h₀.le, h₁⟩)]
    exact div_ne_zero (mul_ne_zero (hn _ (region_zero n ⟨hz, h₁⟩))
      (hn _ (region_one n ⟨hz, h₀.le⟩))) (hn _ (region_middle n ⟨hz, h₀.le, h₁⟩))
  · rw [transfer_right hn (show z ∈ region n (Ici 3) from ⟨hz, h₁⟩)]
    exact hn _ (region_one n ⟨hz, h₀.le⟩)

theorem transfer_fixed {z : Box X} {c : ℂ} (hc : c ≠ 0) (hz : z ∈ stage n)
    (hf : ∀ w ∈ stage (n + 1), w.1 = z.1 → h w = c) : transfer n h z = c := by
  unfold transfer
  split_ifs with h₀ h₁
  · exact hf _ (region_zero n ⟨hz, h₀.le.trans (by norm_num)⟩) rfl
  · exact hf _ (region_one n ⟨hz, le_of_not_gt h₀⟩) rfl
  · have hl : -3 ≤ score n z := le_of_not_gt h₀
    have hr : score n z ≤ 3 := le_of_not_gt h₁
    rw [hf _ (region_zero n ⟨hz, hr⟩) rfl, hf _ (region_one n ⟨hz, hl⟩) rfl,
      hf _ (region_middle n ⟨hz, hl, hr⟩) rfl, mul_div_cancel_right₀ _ hc]

/-- Transfer a solution on a finite stage to the original space. -/
theorem descend (n : ℕ) (A : Set X) (g : C(X, ℂ)) (hg : ∀ x ∈ A, g x ≠ 0)
    (h : Box X → ℂ) (hc : ContinuousOn h (stage n))
    (hn : ∀ z ∈ stage n, h z ≠ 0) (he : ∀ z ∈ stage n, z.1 ∈ A → h z = g z.1) :
    ∃ u : C(X, ℂ), (∀ x, u x ≠ 0) ∧ EqOn u g A := by
  induction n generalizing h with
  | zero =>
    let k : X → Box X := fun x ↦ (x, 0)
    have hm (x) : k x ∈ stage 0 := fun _ hi ↦ (Nat.not_lt_zero _ hi).elim
    have hu : Continuous (h ∘ k) := continuousOn_univ.mp
      (hc.comp (continuous_id.prodMk continuous_const).continuousOn (fun _ _ ↦ hm _))
    exact ⟨⟨_, hu⟩, fun x ↦ hn _ (hm x), fun x hx ↦ he _ (hm x) hx⟩
  | succ n ih =>
    refine ih _ (continuous_transfer hc hn) (transfer_ne hn) ?_
    intro z hz ha
    refine transfer_fixed (hg _ ha) hz ?_
    intro w hw e
    exact (he w hw (e.symm ▸ ha)).trans (congrArg g e)

end Fold

end TopologyByExample.HyperspaceDimension
