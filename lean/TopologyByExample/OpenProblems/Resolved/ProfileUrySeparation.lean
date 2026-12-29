/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileUryAmplification
import Mathlib.Tactic

/-!
# Separation by small isometries

An isometry moving a finite set away from itself can be used twice,
with an appropriate intermediate isometry fixing that set, to double
the separation.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.UrysohnIsometries

@[expose] public noncomputable section

open RecentProgress3Part1

variable {U G : Type} [MetricSpace U] [Group G]


namespace Model

variable (M : Model U G)

variable [t : TopologicalSpace G] [IsTopologicalGroup G]

/-- Arbitrarily small group elements move any given finite set away
from itself by at least the prescribed distance. -/
def Separate (r : ℝ) : Prop :=
  ∀ V ∈ 𝓝 (1 : G), ∀ A : Set U, A.Finite →
    ∃ g ∈ V, ∀ x ∈ A, ∀ y ∈ A, r ≤ dist (M.act g x) y

variable (hle : TopologicalSpace.induced M.act inferInstance ≤ t)

include hle

theorem double (p : U) {r : ℝ} (hr : 0 ≤ r) (h : M.Separate r) : M.Separate (r * 2) := by
  intro V hv A ha
  obtain ⟨W, hw, _, hww⟩ := narrow hv (fun q ↦ q.1 * q.2 * q.1) (by fun_prop) (by simp)
  obtain ⟨D, hd, hfix⟩ := M.small hle hw
  let E := insert p (D ∪ A)
  have hf : E.Finite := (hd.union ha).insert p
  have hn : E.Nonempty := insert_nonempty _ _
  obtain ⟨g, hg, hfar⟩ := h _ hw _ hf
  obtain ⟨k, hk, hs⟩ := M.anchored hf ((ha.image (M.act g)).union (ha.image (M.act g⁻¹))) hr
  have hk' : k ∈ W := hfix k fun x hx ↦ hk x (.inr (.inl hx))
  refine ⟨g * k * g, hww g hg k hk', fun x hx y hy ↦ ?_⟩
  have hy' : radius E r (M.act g⁻¹ y) = r := by
    refine full_radius hn fun z hz ↦ ?_
    rw [M.inverse_dist, dist_comm]
    exact hfar z hz y (.inr (.inr hy))
  rw [M.mul, M.mul, ← (M.iso g⁻¹).dist_eq, M.inv,
    hs _ (.inl (mem_image_of_mem _ hx)) _ (.inr (mem_image_of_mem _ hy)),
    full_radius hn (hfar x (.inr (.inr hx))), hy', mul_two]
  exact le_max_right _ _

theorem separate (p : U) {c : ℝ} (hc : 0 < c) (he : ∀ x, M.Escape x c) (R : ℝ) :
    M.Separate R := by
  have h : M.Separate (c / 2) := by
    intro V hv A ha
    obtain ⟨k, hk, h₁, h₂⟩ := M.displace hle hc he ha hv
    refine ⟨k, hk, fun x hx y hy ↦ ?_⟩
    have ht := dist_triangle (M.act k x) y x
    rw [dist_comm y x] at ht
    linarith [h₁ x hx, h₂ x hx y hy]
  have hn (n : ℕ) : M.Separate (c / 2 * 2 ^ n) := by
    induction n with
    | zero => simpa
    | succ n ih =>
      rw [pow_succ, ← mul_assoc]
      exact M.double hle p (by positivity) ih
  obtain ⟨n, hn'⟩ := pow_unbounded_of_one_lt (R / (c / 2)) (by norm_num : (1 : ℝ) < 2)
  have hr := (div_lt_iff₀ (half_pos hc)).mp hn'
  rw [mul_comm] at hr
  intro V hv A ha
  obtain ⟨g, hg, hfar⟩ := hn n _ hv _ ha
  exact ⟨g, hg, fun x hx y hy ↦ hr.le.trans (hfar x hx y hy)⟩

end Model

end

end TopologyByExample.OpenProblems.Resolved.UrysohnIsometries
