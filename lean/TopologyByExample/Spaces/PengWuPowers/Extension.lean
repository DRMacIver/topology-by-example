/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Base
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Lemmas

/-!
# Extending a countable subgroup with faithful evaluations

A countable additive subgroup whose coordinate maps are injective can be enlarged to
approximate a prescribed function at all coordinates. At each coordinate avoid countably
many values independently.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.PengWuPowers

/-- An intermediate family of multipliers. -/
structure Stage where
  /-- Multipliers combine additively. -/
  group : AddSubgroup (OmegaOne → ℝ)
  /-- Only countably many choices are needed. -/
  countable : Countable group
  /-- Unscaled columns will be among the generators. -/
  one : 1 ∈ group
  /-- Each evaluation has trivial kernel. -/
  faithful : ∀ f ∈ group, ∀ a, f a = 0 → f = 0

namespace Stage

/-- Start with the integer constants. -/
def start : Stage where
  group := AddSubgroup.zmultiples (1 : OmegaOne → ℝ)
  countable := inferInstance
  one := AddSubgroup.mem_zmultiples _
  faithful := by
    intro f hf a ha
    obtain ⟨k, rfl⟩ := AddSubgroup.mem_zmultiples_iff.mp hf
    have hk : (k : ℝ) = 0 := by simpa [zsmul_eq_mul] using ha
    rw [show k = 0 by exact_mod_cast hk, zero_smul]

theorem extend (S : Stage) (x : OmegaOne → ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ T : Stage, S.group ≤ T.group ∧ ∃ f ∈ T.group, ∀ a, dist (f a) (x a) < ε := by
  have : Countable S.group := S.countable
  let bad (a : OmegaOne) (p : S.group × ℤ) : ℝ := -p.1.val a / p.2
  choose f hf hn using fun a ↦ choose_interval (show x a - ε < x a + ε by linarith)
    (countable_range (bad a))
  let H := S.group ⊔ AddSubgroup.zmultiples f
  have hc : Countable H := by
    let g (p : S.group × ℤ) : OmegaOne → ℝ := p.1.val + p.2 • f
    refine countable_coe_iff.mpr ((countable_range g).mono ?_)
    intro y hy
    obtain ⟨u, hu, v, hv, rfl⟩ := AddSubgroup.mem_sup.mp hy
    obtain ⟨z, rfl⟩ := AddSubgroup.mem_zmultiples_iff.mp hv
    exact ⟨(⟨u, hu⟩, z), rfl⟩
  have hfaith : ∀ y ∈ H, ∀ a, y a = 0 → y = 0 := by
    intro y hy a ha
    obtain ⟨u, hu, v, hv, rfl⟩ := AddSubgroup.mem_sup.mp hy
    obtain ⟨z, rfl⟩ := AddSubgroup.mem_zmultiples_iff.mp hv
    by_cases hz : z = 0
    · rw [hz, zero_smul, add_zero] at ha ⊢
      exact S.faithful _ hu a ha
    exfalso
    refine hn a ⟨(⟨u, hu⟩, z), ?_⟩
    change -u a / z = f a
    rw [div_eq_iff (show (z : ℝ) ≠ 0 by exact_mod_cast hz)]
    change u a + z • f a = 0 at ha
    rw [zsmul_eq_mul] at ha
    linarith
  refine ⟨⟨H, hc, AddSubgroup.mem_sup_left S.one, hfaith⟩, le_sup_left, f,
    AddSubgroup.mem_sup_right (AddSubgroup.mem_zmultiples _), fun a ↦ ?_⟩
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith [(hf a).1, (hf a).2]

end Stage

end TopologyByExample.PengWuPowers
