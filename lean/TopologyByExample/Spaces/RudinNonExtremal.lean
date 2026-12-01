/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinTwoCoordinates

/-!
# Rudin's space is not extremally disconnected

The two open sets defined by opposite strict inequalities between the second
and third coordinates are disjoint. Their closures both contain the point
whose two selected coordinates equal `ω₂`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- The second initial ordinal has uncountable cofinality. -/
theorem uncountable_cofinality_omegaTwo : ℵ₀ < (Ordinal.omega.{0} 2).cof := by
  have he : (Ordinal.omega 2).cof = Cardinal.aleph 2 := by
    simpa only [one_add_one_eq_two] using Cardinal.cof_omega_add_one (1 : Ordinal.{0})
  rw [he]
  exact Cardinal.aleph0_lt_aleph.2 (by norm_num)

/-- The point at the top of the two selected `ω₂` coordinates. -/
def pairTop : Space := pairPoint (Ordinal.omega 2) (Ordinal.omega 2) le_rfl le_rfl
  uncountable_cofinality_omegaTwo uncountable_cofinality_omegaTwo

/-- Both strict coordinate inequalities occur in every neighbourhood of the two-coordinate top. -/
theorem pairTop_mem_closure_comparisons :
    pairTop ∈ closure {x : Space | ordinal (x.coord 1) < ordinal (x.coord 2)} ∧
      pairTop ∈ closure {x : Space | ordinal (x.coord 2) < ordinal (x.coord 1)} := by
  have hmeet (U : Set Space) (hU : IsOpen U) (hpU : pairTop ∈ U) :
      (U ∩ {x : Space | ordinal (x.coord 1) < ordinal (x.coord 2)}).Nonempty ∧
      (U ∩ {x : Space | ordinal (x.coord 2) < ordinal (x.coord 1)}).Nonempty := by
    obtain ⟨lower, hp, hbox⟩ := exists_box_self_subset hU hpU
    have h1 : ordinal (lower 1) < Ordinal.omega 2 := by
      simpa only [pairTop, ordinal_pairPoint_one] using ordinal_lt_ordinal.2 ((hp 1).1)
    have h2 : ordinal (lower 2) < Ordinal.omega 2 := by
      simpa only [pairTop, ordinal_pairPoint_two] using ordinal_lt_ordinal.2 ((hp 2).1)
    obtain ⟨a, haL, haU, hca⟩ := exists_cofinality_one_below_omegaTwo (max_lt h1 h2)
    obtain ⟨b, hab, hbU, hcb⟩ := exists_cofinality_one_below_omegaTwo haU
    have ha : ℵ₀ < a.cof := hca ▸ Cardinal.aleph0_lt_aleph_one
    have hb : ℵ₀ < b.cof := hcb ▸ Cardinal.aleph0_lt_aleph_one
    have hother : ∀ n, n ≠ 1 → n ≠ 2 → pairTop.coord n = constantOmegaOne.coord n :=
      fun _ hn1 hn2 ↦ pairPoint_coord_of_ne _ _ _ _ _ _ hn1 hn2
    have hxy : pairPoint a b haU.le hbU.le ha hb ∈ U := by
      apply hbox
      apply pairPoint_mem_box hp hother
      · exact (le_max_left _ _).trans_lt haL
      · simpa only [pairTop, ordinal_pairPoint_one] using haU.le
      · exact ((le_max_right _ _).trans_lt haL).trans hab
      · simpa only [pairTop, ordinal_pairPoint_two] using hbU.le
    have hyx : pairPoint b a hbU.le haU.le hb ha ∈ U := by
      apply hbox
      apply pairPoint_mem_box hp hother
      · exact ((le_max_left _ _).trans_lt haL).trans hab
      · simpa only [pairTop, ordinal_pairPoint_one] using hbU.le
      · exact (le_max_right _ _).trans_lt haL
      · simpa only [pairTop, ordinal_pairPoint_two] using haU.le
    constructor
    · refine ⟨_, hxy, ?_⟩
      change ordinal ((pairPoint a b haU.le hbU.le ha hb).coord 1) <
        ordinal ((pairPoint a b haU.le hbU.le ha hb).coord 2)
      simpa only [ordinal_pairPoint_one, ordinal_pairPoint_two] using hab
    · refine ⟨_, hyx, ?_⟩
      change ordinal ((pairPoint b a hbU.le haU.le hb ha).coord 2) <
        ordinal ((pairPoint b a hbU.le haU.le hb ha).coord 1)
      simpa only [ordinal_pairPoint_one, ordinal_pairPoint_two] using hab
  constructor <;> rw [mem_closure_iff]
  · intro U hU hpU
    exact (hmeet U hU hpU).1
  · intro U hU hpU
    exact (hmeet U hU hpU).2

/-- Rudin's space is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space := by
  intro h
  let := h
  have hd : Disjoint {x : Space | ordinal (x.coord 1) < ordinal (x.coord 2)}
      {x : Space | ordinal (x.coord 2) < ordinal (x.coord 1)} := by
    rw [disjoint_left]
    intro x hx hy
    change ordinal (x.coord 1) < ordinal (x.coord 2) at hx
    change ordinal (x.coord 2) < ordinal (x.coord 1) at hy
    exact hx.not_gt hy
  have hdc := ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd
    (isOpen_ordinal_lt 1 2) (isOpen_ordinal_lt 2 1)
  exact disjoint_left.1 hdc pairTop_mem_closure_comparisons.1 pairTop_mem_closure_comparisons.2

end TopologyByExample.RudinDowker
