/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Seams
public import TopologyByExample.Theorems.FixedPointSweep.FixedRegion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Positivity

/-!
# Making the fixed set finite by one last translation

Use the displacement map x minus f(x). Its value at every new
fixed point is a prescribed small vector. Avoid the exceptional
values for the finite rule list, and taper the translation to the
identity outside the cylinder's neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {ε : ℝ}

theorem final_shift (f : E m ≃ₜ E m)
    (h : ∀ x ∈ cylinder m, f x = x → LocalRules f x) (hε : 0 < ε) :
    ∃ L : E m ≃ₜ E m, (∀ y, dist (L y) y < ε) ∧ (∀ y, 2 ≤ ‖y‖ → L y = y) ∧
      {x ∈ cylinder m | (f.trans L) x = x}.Finite ∧
      ∀ x ∈ cylinder m, (f.trans L) x = x → AffineAt (f.trans L) x := by
  obtain ⟨U, ho, hr, hu, a, ha, hs⟩ := fixed_region f.continuous h
  let D (x) := x - f x
  have hd : Rules U D := (Rules.identity U).sub hr
  obtain ⟨G, -, hg, he⟩ := hd.generic_fibre (continuous_id.sub f.continuous)
  obtain ⟨v, hv, hv'⟩ := Metric.mem_closure_iff.mp (hg (0 : E m))
    (min ε (min a (1 / 4))) (by positivity)
  rw [dist_comm, dist_zero_right] at hv'
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp hv'
  obtain ⟨h₂, h₃⟩ := lt_min_iff.mp h₂
  obtain ⟨L, hl⟩ := tent_homeo (d := 1 / 2) (v := v) (by norm_num) (by linarith) (3 / 2)
  have hm (y) : dist (L y) y ≤ ‖v‖ := by
    rw [hl, dist_eq_norm, add_sub_cancel_left]
    exact tent_smul_le _ _ _ _
  have hf (x) (hx : x ∈ U) : (f.trans L) x = f x + v := by
    rw [Homeomorph.trans_apply, hl, tent_in (by norm_num) (hu x hx).le, one_smul]
  have mem (x) (hx : x ∈ cylinder m) (e : (f.trans L) x = x) : x ∈ U ∧ D x = v := by
    have hu' : x ∈ U := by
      apply hs x hx
      have h := (hm (f x)).trans_lt h₂
      change L (f x) = x at e
      rwa [e, dist_comm] at h
    refine ⟨hu', ?_⟩
    rw [hf _ hu'] at e
    exact sub_eq_iff_eq_add.mpr (by rw [add_comm]; exact e.symm)
  obtain ⟨hfin, haff⟩ := he v hv
  refine ⟨L, fun y ↦ (hm y).trans_lt h₁, ?_, ?_, ?_⟩
  · intro y hy
    rw [hl, tent_out (by norm_num) (by linarith), zero_smul, add_zero]
  · exact hfin.subset fun x hx ↦ mem x hx.1 hx.2
  · intro x hx e
    obtain ⟨hu', hd'⟩ := mem x hx e
    obtain ⟨A, b, hA⟩ := haff x (by rwa [ho.interior_eq]) hd'
    refine ⟨LinearMap.id - A, v - b, ?_⟩
    filter_upwards [ho.eventually_mem hu', hA] with y hy hey
    rw [hf _ hy, LinearMap.sub_apply, LinearMap.id_apply]
    have e' : f y = y - (A y + b) := by rw [← hey]; exact (sub_sub_cancel _ _).symm
    rw [e']
    abel

end TopologyByExample.FixedPointIndex.Sweep
