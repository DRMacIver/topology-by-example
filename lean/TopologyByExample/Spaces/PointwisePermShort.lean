/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermZariski
public import TopologyByExample.Spaces.PointwisePermLevels

/-!
# Finite support levels in the shorter restricted Zariski topology

Inequalities between conjugates of a single involution suffice
for the T₁ axiom and for isolating each permutation within a level
of fixed finite support size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

theorem short_open (a s : d.Space) (hs : s * s = 1) :
    IsOpen[d.short] (d.fibre s (a * s * a⁻¹))ᶜ :=
  isOpen_generateFrom_of_mem ⟨a, s, hs, rfl⟩

theorem short_t1 : @T1Space d.Space d.short := by
  classical
  let : TopologicalSpace d.Space := d.short
  apply t1Space_iff_exists_open.mpr
  intro g f h
  have hne : ∃ x, d.act (f⁻¹ * g) x ≠ x := by
    by_contra! hn
    exact h (inv_mul_eq_one.mp (d.act_injective (Equiv.ext hn))).symm
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := ((finite_singleton (d.act (f⁻¹ * g) x)).insert x).exists_notMem
  let s := d.transposition x y
  refine ⟨_, d.short_open f s (d.swap_square _ _), ?_, fun h' ↦ h' rfl⟩
  intro he
  change g * s * g⁻¹ = f * s * f⁻¹ at he
  have hc : (f⁻¹ * g) * s = s * (f⁻¹ * g) := by
    rw [mul_assoc, mul_inv_eq_iff_eq_mul.mp he, mul_assoc f s, mul_assoc f,
      inv_mul_cancel_left, mul_assoc]
  exact swap_detects hx (fun h' ↦ hy (Or.inr h'.symm)) (fun h' ↦ hy (Or.inl h'.symm))
    (congrArg d.act hc)

theorem short_levels (n : ℕ) :
    IsClosed[d.short] (d.level n) ∧ @IsDiscrete d.Space d.short (d.exactLevel n) := by
  let : TopologicalSpace d.Space := d.short
  let : T1Space d.Space := d.short_t1
  have ho (s : d.Space) (hs : s * s = 1) : IsOpen (id ⁻¹' (d.central s)ᶜ) := by
    rw [preimage_id, d.central_fibre]
    simpa only [one_mul, inv_one, mul_one] using d.short_open 1 s hs
  exact ⟨d.level_closed ho n, d.level_discrete Function.injective_id ho n⟩

end Data

end TopologyByExample.PointwisePerm
