/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondCylinder
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Cardinal bounds for diamond tables

Finite point codes and finite cylinders have cardinality at most the
continuum. Under diamond the continuum has cardinality aleph one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

open Cardinal

theorem mk_stage (h : Diamond) : #I = 𝔠 := by
  rw [h.continuum_hypothesis]
  exact (RudinDowker.cardinal_index 0).trans (by rw [Nat.cast_zero, zero_add])

theorem mk_code (h : Diamond) : #Code ≤ 𝔠 := by
  have hr : #R = 𝔠 := by
    simp only [R, mk_sum, lift_id, mk_nat, mk_stage h]
    exact Cardinal.add_eq_right aleph0_lt_continuum.le aleph0_lt_continuum.le
  have hf : #F ≤ 𝔠 := mk_le_aleph0.trans aleph0_lt_continuum.le
  have hp : #P ≤ 𝔠 := by
    simp only [P, mk_arrow, lift_id, mk_nat]
    exact (power_le_power_right hf).trans_eq continuum_power_aleph0
  refine (mk_list_le_max _).trans (max_le aleph0_lt_continuum.le ?_)
  simp only [mk_prod, lift_id, hr]
  calc
    _ ≤ 𝔠 * 𝔠 := by gcongr
    _ = _ := continuum_mul_self

theorem mk_cyl (h : Diamond) : #Cyl ≤ 𝔠 := by
  have hj : #J = 𝔠 := by
    simp only [J, mk_sum, mk_prod, lift_id, mk_nat, mk_stage h,
      aleph0_mul_aleph0, mul_aleph0_eq aleph0_lt_continuum.le]
    exact Cardinal.add_eq_right aleph0_lt_continuum.le aleph0_lt_continuum.le
  rw [Cyl, mk_sigma]
  refine (sum_le_sum _ (fun _ ↦ ℵ₀) (fun d ↦ mk_le_aleph0)).trans ?_
  simp only [sum_const, lift_id, mk_finset_of_infinite J, hj,
    mul_aleph0_eq aleph0_lt_continuum.le, le_refl]

theorem table_embedding {B : Type} (h : Diamond) (hb : #B ≤ 𝔠) :
    Nonempty ((ℕ × ℕ) × I × I × B ↪ I) := by
  change #((ℕ × ℕ) × I × I × B) ≤ #I
  simp only [mk_prod, lift_id, mk_nat, mk_stage h, aleph0_mul_aleph0]
  calc
    _ ≤ ℵ₀ * (𝔠 * (𝔠 * 𝔠)) := by gcongr
    _ = 𝔠 := by rw [continuum_mul_self, continuum_mul_self,
      aleph0_mul_eq aleph0_lt_continuum.le]

end TopologyByExample.Alpha.DiamondGroup
