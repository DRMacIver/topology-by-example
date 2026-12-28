/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermShort

/-!
# Transpositions escaping conjugacy constraints

In the shorter restricted Zariski topology, transpositions of
a fixed point with a variable point converge to the identity
along the cofinite filter. This convergence fails pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Equiv

namespace Data

variable (d : Data)

theorem swap_escapes (x : d.I) {s t : d.Space} (h : s ≠ t) :
    ∀ᶠ y in cofinite, d.transposition x y ∉ d.fibre s t := by
  classical
  filter_upwards [eventually_cofinite_ne x, eventually_cofinite_ne (d.act s x),
    eventually_cofinite_ne ((d.act s).symm (d.act t x)),
    eventually_cofinite_ne ((d.act t).symm (d.act s x))] with y hy hs ht hu
  rw [ne_eq, eq_symm_apply] at ht hu
  intro he
  have hf := mul_inv_eq_iff_eq_mul.mp he
  have ha (a : d.I) : swap x y (d.act s a) = d.act t (swap x y a) :=
    congrArg (fun g ↦ d.act g a) hf
  by_cases hx : d.act s x = x
  · by_cases hz : d.act s y = y
    · apply h
      apply mul_right_cancel (b := d.transposition x y)
      rw [← hf]
      apply mul_inv_eq_iff_eq_mul.mp
      rw [d.conjugate_swap, hx, hz]
    have hne := (d.act s).injective.ne hy
    rw [hx] at hne
    have hc := ha y
    rw [swap_apply_right, swap_apply_of_ne_of_ne hne hz] at hc
    exact ht hc
  have hc := ha x
  rw [swap_apply_left, swap_apply_of_ne_of_ne hx hs.symm] at hc
  exact hu hc.symm

theorem tendsto_short (x : d.I) :
    Tendsto (d.transposition x) cofinite (@nhds d.Space d.short 1) := by
  apply tendsto_nhds_generateFrom_iff.mpr
  rintro _ ⟨a, b, -, rfl⟩ h
  change (1 : d.Space) * b * 1⁻¹ ≠ a * b * a⁻¹ at h
  rw [one_mul, inv_one, mul_one] at h
  exact d.swap_escapes x h

theorem short_strict : d.long < d.short := by
  classical
  refine lt_of_le_of_ne (generateFrom_anti subset_union_left) ?_
  intro he
  obtain ⟨x⟩ := (inferInstance : Nonempty d.I)
  have ht := d.tendsto_short x
  rw [← he, d.long_eq] at ht
  obtain ⟨y, hy, hx⟩ := ((d.tendsto_iff.mp ht x).and (eventually_cofinite_ne x)).exists
  exact hx (by simpa using hy)

end Data

end TopologyByExample.PointwisePerm
