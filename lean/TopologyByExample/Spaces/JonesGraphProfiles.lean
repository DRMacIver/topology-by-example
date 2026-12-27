/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphBands
public import TopologyByExample.Spaces.JonesGraphInterpolation

/-!
# Local perturbations with prescribed zero sets

Two perturbations are useful at the first input. A tilted bump changes
the slope without moving a selected point. Multiplying by a polynomial
vanishing on all marked inputs leaves every other input in the first
interval free to move.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Pulse

theorem tilted {P : Set ℝ} (hp : P.Finite) (x : ℝ) :
    ∃ b : Pulse, (∀ t ∈ P, b.f t = 0) ∧ b.f x = 0 ∧ deriv b.f x = 1 ∧
      ∀ t ∈ P, t ≠ x → t ∉ tsupport b.f := by
  obtain ⟨c, hc, he⟩ := Pulse.away (hp.sdiff (t := {x})) (show x ∉ P \ {x} by simp)
  let f (t : ℝ) := t - x
  have hf : ContDiff ℝ 1 f := contDiff_id.sub contDiff_const
  let b : Pulse := ⟨fun t ↦ c.f t * f t, c.smooth.mul hf, c.compact.mul_right⟩
  have ht (t) (h : t ∈ P) (hn : t ≠ x) : t ∉ tsupport b.f :=
    fun hu ↦ hc _ ⟨h, hn⟩ (tsupport_mul_subset_left hu)
  have hx : b.f x = 0 := by change c.f x * (x - x) = 0; simp
  refine ⟨b, fun t h ↦ ?_, hx, ?_, ht⟩
  · by_cases hn : t = x
    · exact hn.symm ▸ hx
    exact zero (ht _ h hn)
  have hh : b.f =ᶠ[𝓝 x] f := he.mono fun t h ↦
    (congrArg (· * f t) h).trans (one_mul _)
  rw [hh.deriv_eq]
  exact ((hasDerivAt_id' x).sub_const x).deriv

theorem marked {n : ℕ} (k : Bands n) {P : Set ℝ} (hp : P.Finite) :
    ∃ b : Pulse, (∀ t ∈ P, b.f t = 0) ∧ ∀ u ∈ k.box, (u 0 ∉ P → b.f (u 0) ≠ 0) ∧
      ∀ i, i ≠ 0 → u i ∉ tsupport b.f := by
  classical
  let c : ContDiffBump (k.center 0 : ℝ) := ⟨k.r, 2 * (k.r : ℝ), k.pos, by linarith [k.pos]⟩
  let f (t : ℝ) := ∏ y ∈ hp.toFinset, (t - y)
  have hf : ContDiff ℝ 1 f := contDiff_prod (f := fun y t ↦ t - y)
    (fun _ _ ↦ contDiff_id.sub contDiff_const)
  refine ⟨⟨fun t ↦ c t * f t, c.contDiff.mul hf, c.hasCompactSupport.mul_right⟩, ?_, ?_⟩
  · intro t ht
    have ht' : t ∈ hp.toFinset := hp.mem_toFinset.mpr ht
    have hz : f t = 0 := Finset.prod_eq_zero ht' (sub_self _)
    exact (congrArg (c t * ·) hz).trans (mul_zero _)
  intro u hu
  refine ⟨fun hn ↦ mul_ne_zero ?_ ?_, ?_⟩
  · exact (c.one_of_mem_closedBall (hu 0)).symm ▸ one_ne_zero
  · exact Finset.prod_ne_zero_iff.mpr fun y hy ↦ sub_ne_zero.mpr
      fun h ↦ hn (h.symm ▸ hp.mem_toFinset.mp hy)
  intro i hi hs
  have hm := tsupport_mul_subset_left hs
  rw [c.tsupport_eq] at hm
  exact (Bands.outside hu (Ne.symm hi)).not_ge hm

end Pulse

theorem Draft.Perturbed.agreeAt {d e : Draft} {b : Pulse} {u v w x : ℝ}
    (h : Perturbed d e b u v w) (hx : x ∉ tsupport b.f) :
    e.axis.AgreeAt d.axis x := by
  exact ⟨by rw [h.axis, Pulse.zero hx, mul_zero, add_zero],
    by rw [h.slope, deriv_of_notMem_tsupport hx, mul_zero, add_zero]⟩

end TopologyByExample.JonesGraph
