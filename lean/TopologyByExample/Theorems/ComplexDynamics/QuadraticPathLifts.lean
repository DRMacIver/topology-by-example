/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticSkew
public import TopologyByExample.Theorems.PlaneTopology.ContinuousRoots
import Mathlib.Tactic.LinearCombination

/-!
# Lifting paths through iterates of the quadratic family

Both parameter and target may move along the path. A prescribed
preimage extends even when a critical value is crossed. There is
also a continuous choice of fixed point over every parameter path.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample

variable {p g : I → ℂ} {z : ℂ}

/-- A moving target admits a continuous quadratic preimage path
with the prescribed initial value. -/
theorem exists_quadratic_path_lift (hp : Continuous p) (hg : Continuous g)
    (hz : quadraticMap (p 0) z = g 0) :
    ∃ h : I → ℂ, Continuous h ∧ h 0 = z ∧ ∀ t, quadraticMap (p t) (h t) = g t := by
  obtain ⟨h, hh, h₀, he⟩ := exists_continuous_path_root (hg.sub hp) two_ne_zero
    (show z ^ 2 = g 0 - p 0 from eq_sub_iff_add_eq.mpr hz)
  exact ⟨h, hh, h₀, fun t ↦ eq_sub_iff_add_eq.mp (he t)⟩

/-- Any finite backward orbit lifts along any path of parameters
and targets, with no restriction at the critical value. -/
theorem exists_quadratic_path_lift_iterate (hp : Continuous p) (hg : Continuous g) {n : ℕ}
    (hz : (quadraticMap (p 0))^[n] z = g 0) :
    ∃ h : I → ℂ, Continuous h ∧ h 0 = z ∧ ∀ t, (quadraticMap (p t))^[n] (h t) = g t := by
  induction n generalizing z with
  | zero => exact ⟨g, hg, hz.symm, fun _ ↦ rfl⟩
  | succ n ih =>
    rw [iterate_succ_apply] at hz
    obtain ⟨k, hk, hk₀, he⟩ := ih hz
    obtain ⟨h, hh, h₀, hf⟩ := exists_quadratic_path_lift hp hk hk₀.symm
    exact ⟨h, hh, h₀, fun t ↦ by rw [iterate_succ_apply, hf, he]⟩

/-- Every iterate of the skew product lifts paths, including at the
critical line. -/
theorem exists_path_lift_quadraticSkew {x y : ℂ × ℂ} (n : ℕ)
    (γ : Path (quadraticSkew^[n] x) y) :
    ∃ (w : ℂ × ℂ) (δ : Path x w), ∀ t, quadraticSkew^[n] (δ t) = γ t := by
  have hγ : γ 0 = (x.1, (quadraticMap x.1)^[n] x.2) := γ.source.trans
    (iterate_quadraticSkew x.1 x.2 n)
  have hx : (quadraticMap (γ 0).1)^[n] x.2 = (γ 0).2 := by rw [hγ]
  obtain ⟨s, hs, h₀, he⟩ :=
    exists_quadratic_path_lift_iterate γ.continuous.fst γ.continuous.snd hx
  let f : I → ℂ × ℂ := fun t ↦ ((γ t).1, s t)
  refine ⟨f 1, ⟨⟨f, γ.continuous.fst.prodMk hs⟩, ?_, rfl⟩, fun t ↦ ?_⟩
  · change ((γ 0).1, s 0) = x
    rw [hγ, h₀]
  · change quadraticSkew^[n] ((γ t).1, s t) = γ t
    rw [iterate_quadraticSkew, he]

/-- A fixed point can be chosen continuously along any parameter
path, starting with either root of the fixed point equation. -/
theorem exists_quadratic_fixed_path (hp : Continuous p) (hz : quadraticMap (p 0) z = z) :
    ∃ h : I → ℂ, Continuous h ∧ h 0 = z ∧ ∀ t, quadraticMap (p t) (h t) = h t := by
  change z ^ 2 + p 0 = z at hz
  have hq : (z - 1 / 2) ^ 2 = 1 / 4 - p 0 := by linear_combination hz
  obtain ⟨h, hh, h₀, he⟩ := exists_continuous_path_root
    (continuous_const.sub hp) two_ne_zero hq
  refine ⟨fun t ↦ h t + 1 / 2, hh.add continuous_const, by simp only [h₀, sub_add_cancel],
    fun t ↦ ?_⟩
  change (h t + 1 / 2) ^ 2 + p t = h t + 1 / 2
  have he' : h t ^ 2 = 1 / 4 - p t := he t
  linear_combination he'

end TopologyByExample
