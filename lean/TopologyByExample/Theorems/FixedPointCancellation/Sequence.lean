/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Graph
public import TopologyByExample.Theorems.FixedPointMixedProjection
import Mathlib.Tactic.Linarith

/-!
# Adding all coordinates while preserving stationary germs

Each coordinate change preserves an ambient neighbourhood of the
stationary points. A finite composite has the same property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {m : ℕ} {X : Type*} [TopologicalSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Prescribe small coordinate changes on the graph and keep the full
ambient germ stationary over the protected set. -/
theorem sequence {u b : X → V} (hu : Continuous u) (hb : Continuous b)
    (hi : ∀ i : Fin m, ∀ x y, (∀ j, j ≠ i →
      addBefore (u x) (b x) i j = addBefore (u y) (b y) i j) → x = y)
    {A : ℝ} (hA : 0 < A) (hB : ∀ x, ‖b x‖ ≤ A)
    {S : Set X} (hS : IsCompact S) (hs : ∀ x ∈ S, ∀ᶠ y in 𝓝 x, b y = 0) :
    ∃ g : V ≃ₜ V, (∀ y, dist (g y) y ≤ m * A) ∧
      (∀ y, (∀ x, 4 * A ≤ dist y (u x)) → g y = y) ∧
      (∀ x ∈ S, ∀ᶠ y in 𝓝 (u x), g y = y) ∧ ∀ x, g (u x) = u x + b x := by
  let p (k : ℕ) (x : X) := addBefore (u x) (b x) k
  have hp (k x) : dist (p k x) (u x) ≤ A := by
    rw [dist_pi_le_iff hA.le]
    intro j
    change dist (u x j + if j.val < k then b x j else 0) (u x j) ≤ A
    rw [dist_eq_norm, add_sub_cancel_left]
    split_ifs
    · exact (norm_le_pi_norm _ j).trans (hB x)
    rw [norm_zero]
    exact hA.le
  have aux (k : ℕ) (hk : k ≤ m) :
      ∃ g : V ≃ₜ V, (∀ y, dist (g y) y ≤ k * A) ∧
        (∀ y, (∀ x, 4 * A ≤ dist y (u x)) → g y = y) ∧
        (∀ x ∈ S, ∀ᶠ y in 𝓝 (u x), g y = y) ∧ ∀ x, g (u x) = p k x := by
    induction k with
    | zero =>
      exact ⟨.refl _, fun y ↦ by simp, fun _ _ ↦ rfl,
        fun _ _ ↦ Eventually.of_forall fun _ ↦ rfl, fun x ↦ (addBefore_zero _ _).symm⟩
    | succ k ih =>
      obtain ⟨f, hd, hf, hp', he⟩ := ih (Nat.le_of_succ_le hk)
      let i : Fin m := ⟨k, hk⟩
      have hw (x) : |b x i| ≤ A := by
        rw [← Real.norm_eq_abs]
        exact (norm_le_pi_norm _ i).trans (hB x)
      obtain ⟨g, hg, ho, hg', hj, hg₁⟩ := coordinate i
        (continuous_addBefore hu hb k) (continuous_pi_iff.mp hb i) (hi i)
        hA hw hS (fun x hx ↦ (hs x hx).mono fun _ h ↦ congrFun h i)
      refine ⟨f.trans g, fun y ↦ ?_, fun y hy ↦ ?_, fun x hx ↦ ?_, fun x ↦ ?_⟩
      · refine (dist_triangle _ (f y) _).trans ((add_le_add (hg _) (hd _)).trans ?_)
        rw [Nat.cast_succ, add_mul, one_mul, add_comm]
      · rw [Homeomorph.trans_apply, hf y hy]
        apply ho
        intro x
        change 3 * A ≤ dist y (p k x)
        linarith only [hp k x, hy x, dist_triangle y (p k x) (u x)]
      · have hz : p k x = u x := by ext; simp [p, addBefore, (hs x hx).self_of_nhds]
        have hu' := hg' x hx
        change ∀ᶠ y in 𝓝 (p k x), g y = y at hu'
        rw [hz] at hu'
        filter_upwards [hp' x hx, hu'] with y h₀ h₁
        rw [Homeomorph.trans_apply, h₀, h₁]
      rw [Homeomorph.trans_apply, he]
      ext j
      by_cases hji : j = i
      · subst j
        exact (hg₁ x).trans (by simp [p, i, addBefore])
      rw [hj _ _ hji]
      have : j.val ≠ k := fun h ↦ hji (Fin.ext h)
      simp only [p, addBefore, show j.val < k + 1 ↔ j.val < k by omega]
  obtain ⟨g, h, h', h'', he⟩ := aux m le_rfl
  exact ⟨g, h, h', h'', fun x ↦ (he x).trans (addBefore_all _ _)⟩

end TopologyByExample.FixedPointIndex.Cancellation
