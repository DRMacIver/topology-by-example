/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Rank
import TopologyByExample.Theorems.FixedPointCancellation.Dual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module

/-!
# Making a prescribed line into a contracted eigenline

A preliminary small change ensures that the chosen line is not
already invariant. For the rank-one update to the desired eigenvalue,
the signs of the two scalar tests then determine a suitable choice
between the two values one half and minus one half.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E F : Type} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

variable {A : E × ℝ →ₗ[ℝ] E × ℝ}

private theorem horizontal {x : E × ℝ} (hne : (A (0, 1)).1 ≠ 0)
    (hx : A x = (0, 1)) : x.1 ≠ 0 := by
  intro h
  have he : x = x.2 • ((0, 1) : E × ℝ) := Prod.ext
    (by change x.1 = x.2 • (0:E); rw [h, smul_zero]) (mul_one _).symm
  rw [he, map_smul] at hx
  have hz : x.2 • (A (0, 1)).1 = 0 := congrArg Prod.fst hx
  have h₀ := (smul_eq_zero.mp hz).resolve_right hne
  have h₁ : x.2 * (A (0, 1)).2 = 1 := congrArg Prod.snd hx
  rw [h₀, zero_mul] at h₁
  exact zero_ne_one h₁

variable [FiniteDimensional ℝ E]

private theorem break_line [Nontrivial E] (h : Regular A) :
    ∃ B, Connects A B ∧ Regular B ∧ (B (0, 1)).1 ≠ 0 := by
  by_cases he : (A (0, 1)).1 = 0
  · obtain ⟨x, hx⟩ := exists_ne (0 : E)
    obtain ⟨t, ht, hs⟩ := h.rank_small (x, 0) (LinearMap.snd ℝ _ _)
    refine ⟨_, hs.connects, hs.right, ?_⟩
    change (A (0, 1)).1 + (1 : ℝ) • t • x ≠ 0
    rw [he, one_smul, zero_add]
    exact smul_ne_zero ht.ne' hx
  exact ⟨A, h.stay, h, he⟩

private theorem choose_slope {d : ℝ} (hd : d ≠ 0) :
    ∃ a : ℝ, (a = 1 / 2 ∨ a = -(1 / 2)) ∧ 0 < a * d := by
  rcases lt_or_gt_of_ne hd with hd | hd
  · exact ⟨_, Or.inr rfl, by linarith⟩
  exact ⟨_, Or.inl rfl, by linarith⟩

/-- Deform to a regular map having a specified contracted eigenline. -/
theorem Regular.eigenline [Nontrivial E] (h : Regular A) :
    ∃ (B : E × ℝ →ₗ[ℝ] E × ℝ) (a : ℝ), Connects A B ∧ Regular B ∧
      (a = 1 / 2 ∨ a = -(1 / 2)) ∧ B (0, 1) = a • ((0, 1) : E × ℝ) := by
  obtain ⟨B, hB, hb, he⟩ := break_line h
  let e : E × ℝ := (0, 1)
  obtain ⟨u, hu⟩ := LinearMap.surjective_of_injective hb.sub_injective e
  obtain ⟨v, hv⟩ := LinearMap.surjective_of_injective hb.injective e
  have hn : (((LinearMap.id - B) : E × ℝ →ₗ[ℝ] E × ℝ) e).1 ≠ 0 := by
    change (0 : E) - (B (0, 1)).1 ≠ 0
    rwa [zero_sub, neg_ne_zero]
  obtain ⟨φ, hφ, hφu, hφv⟩ := axis_functional (horizontal hn hu) (horizontal he hv)
  change u - B u = e at hu
  change φ e = 1 at hφ
  obtain ⟨a, ha, hp⟩ := choose_slope hφv
  let w := a • e - B e
  have hleg : Leg B (B + φ.smulRight w) := by
    apply hb.rank_leg (u := a • v - e) (v := e - (1 - a) • u)
    · rw [map_sub, map_smul, hv]
    · rw [map_sub, map_smul]
      unfold w
      have hbu : B u = u - e := by rw [← hu]; abel
      rw [hbu]
      module
    · rw [map_sub, map_smul, hφ, smul_eq_mul]
      linarith
    · rw [map_sub, map_smul, hφ, smul_eq_mul]
      rcases ha with rfl | rfl <;> linarith
  refine ⟨_, a, hB.trans hleg.connects, hleg.right, ha, ?_⟩
  change B e + φ e • (a • e - B e) = a • e
  rw [hφ, one_smul, add_sub_cancel]

end TopologyByExample.FixedPointIndex.Cancellation
