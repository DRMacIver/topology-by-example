/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinProfileBasic

/-!
# The two-coordinate subspaces of Rudin's space

Keep all coordinates except the second and third equal to `ω₁`. These two
coordinates may take any values at most `ω₂` of uncountable cofinality. Strict
comparison of any two coordinates defines an open set in the box topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Change the second and third coordinates, keeping all the others equal to `ω₁`. -/
def pairPoint (a b : Ordinal.{0}) (ha : a ≤ Ordinal.omega 2) (hb : b ≤ Ordinal.omega 2)
    (hca : ℵ₀ < a.cof) (hcb : ℵ₀ < b.cof) : Space :=
  replaceCoordinate (replaceCoordinate constantOmegaOne 1 (coordinate 1 a ha)
    ((ordinal_coordinate 1 a ha).symm ▸ hca)) 2
    (coordinate 2 b (hb.trans (Ordinal.omega.monotone le_self_add)))
    ((ordinal_coordinate 2 b _).symm ▸ hcb)

@[simp]
theorem ordinal_pairPoint_one (a b : Ordinal.{0}) (ha hb hca hcb) :
    ordinal ((pairPoint a b ha hb hca hcb).coord 1) = a := by
  simp only [pairPoint, replaceCoordinate, Function.update_of_ne (by decide : (1 : ℕ) ≠ 2),
    Function.update_self]
  exact ordinal_coordinate _ _ _

@[simp]
theorem ordinal_pairPoint_two (a b : Ordinal.{0}) (ha hb hca hcb) :
    ordinal ((pairPoint a b ha hb hca hcb).coord 2) = b := by
  simp only [pairPoint, replaceCoordinate, Function.update_self]
  exact ordinal_coordinate _ _ _

/-- All untouched coordinates remain at the first uncountable ordinal. -/
theorem pairPoint_coord_of_ne (a b : Ordinal.{0}) (ha hb hca hcb) {n : ℕ}
    (hn1 : n ≠ 1) (hn2 : n ≠ 2) :
    (pairPoint a b ha hb hca hcb).coord n = constantOmegaOne.coord n := by
  simp only [pairPoint, replaceCoordinate, Function.update_of_ne hn1,
    Function.update_of_ne hn2]

/-- Membership of a two-coordinate point in a self-bounded box. -/
theorem pairPoint_mem_box {p : Space} {lower : Ambient} (hp : p ∈ box lower p.coord)
    (hother : ∀ n, n ≠ 1 → n ≠ 2 → p.coord n = constantOmegaOne.coord n)
    (a b : Ordinal.{0}) (ha hb hca hcb)
    (haL : ordinal (lower 1) < a) (haU : a ≤ ordinal (p.coord 1))
    (hbL : ordinal (lower 2) < b) (hbU : b ≤ ordinal (p.coord 2)) :
    pairPoint a b ha hb hca hcb ∈ box lower p.coord := by
  intro n
  by_cases hn1 : n = 1
  · subst n
    constructor <;> first | apply ordinal_lt_ordinal.1 | apply ordinal_le_ordinal.1
    · simpa only [ordinal_pairPoint_one] using haL
    · simpa only [ordinal_pairPoint_one] using haU
  · by_cases hn2 : n = 2
    · subst n
      constructor <;> first | apply ordinal_lt_ordinal.1 | apply ordinal_le_ordinal.1
      · simpa only [ordinal_pairPoint_two] using hbL
      · simpa only [ordinal_pairPoint_two] using hbU
    · rw [pairPoint_coord_of_ne _ _ _ _ _ _ hn1 hn2, ← hother n hn1 hn2]
      exact hp n

/-- Strict comparison of two coordinates is open. -/
theorem isOpen_ordinal_lt (m n : ℕ) :
    IsOpen {x : Space | ordinal (x.coord m) < ordinal (x.coord n)} := by
  rw [isOpen_iff_mem_nhds]
  intro x hx
  change ordinal (x.coord m) < ordinal (x.coord n) at hx
  let c : Coordinate n := coordinate n (ordinal (x.coord m)) (hx.le.trans (ordinal_le _))
  let lower : Ambient := Function.update zero n c
  have hxl : x ∈ box lower x.coord := by
    intro k
    by_cases hkn : k = n
    · subst k
      refine ⟨?_, le_rfl⟩
      apply ordinal_lt_ordinal.1
      simpa only [lower, Function.update_self, c, ordinal_coordinate] using hx
    · simpa only [lower, Function.update_of_ne hkn] using mem_box_zero_self x k
  apply mem_of_superset ((isOpen_box lower x.coord).mem_nhds hxl)
  intro y hy
  have hlo : ordinal (x.coord m) < ordinal (y.coord n) := by
    have h := ordinal_lt_ordinal.2 ((hy n).1)
    simpa only [lower, Function.update_self, c, ordinal_coordinate] using h
  exact (ordinal_le_ordinal.2 ((hy m).2)).trans_lt hlo

/-- A specified coordinate value is a closed condition. -/
theorem isClosed_coordinate_eq (n : ℕ) (a : Coordinate n) :
    IsClosed {x : Space | x.coord n = a} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  change x.coord n ≠ a at hx
  rcases lt_or_gt_of_ne hx with hlt | hgt
  · apply mem_of_superset ((isClopen_coordinate_le n (x.coord n)).isOpen.mem_nhds
      (show x.coord n ≤ x.coord n from le_rfl))
    intro y hy hyeq
    change y.coord n ≤ x.coord n at hy
    change y.coord n = a at hyeq
    exact hlt.not_ge (hyeq ▸ hy)
  · apply mem_of_superset ((isClopen_coordinate_le n a).isClosed.isOpen_compl.mem_nhds
      (not_le.2 hgt))
    intro y hy hyeq
    change ¬y.coord n ≤ a at hy
    change y.coord n = a at hyeq
    exact hy (hyeq ▸ le_rfl)

/-- Uncountable-cofinality ordinals are cofinal below `ω₂`. -/
theorem exists_cofinality_one_below_omegaTwo {a : Ordinal.{0}} (ha : a < Ordinal.omega 2) :
    ∃ b : Ordinal.{0}, a < b ∧ b < Ordinal.omega 2 ∧ b.cof = ℵ₁ := by
  refine ⟨a + ω₁, lt_add_of_pos_right _ (Ordinal.omega_pos _),
    Ordinal.isPrincipal_add_omega 2 ha (Ordinal.omega_strictMono (by norm_num)), ?_⟩
  rw [Ordinal.cof_add _ (Ordinal.omega_pos _).ne', Cardinal.cof_omega_one]

end TopologyByExample.RudinDowker
