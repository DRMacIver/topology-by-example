/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerTree
public import TopologyByExample.Spaces.ErdosSigmaCompact

/-!
# A sequence of open covers for Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MengerMore

open CoverGames ErdosSpace

/-- Avoid the selections at each coordinate by choosing a nearby rational. -/
theorem erdos : ¬Wins .point .fin .sequence ErdosSpace := by
  intro h
  choose r hi hp hu using fun n : ℕ ↦
    exists_irrational_btwn (show 0 < (1/2 : ℝ)^n by positivity)
  let V (n : ℕ) : Sweep ErdosSpace :=
    { sets := fun k ↦ {x | 1 / ((k : ℝ)+1) < |inclusion x n - r n|}
      opened := fun k ↦ isOpen_lt continuous_const
        ((continuous_coordinate n).sub continuous_const).abs
      mono := by
        intro k l h x hx
        change 1 / ((l : ℝ)+1) < |inclusion x n - r n|
        apply lt_of_le_of_lt _ (show 1 / ((k : ℝ)+1) < |inclusion x n - r n| from hx)
        exact one_div_le_one_div_of_le (by positivity) (by gcongr)
      full := by
        intro x
        have hn : inclusion x n ≠ r n :=
          fun he ↦ hi n ⟨coordinate x n, (coordinate_cast x n).trans he⟩
        exact exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr hn)) }
  obtain ⟨b, hb⟩ := bounded V h
  have aux (n : ℕ) : ∃ q : ℚ, ‖q‖ ≤ (1/2 : ℝ)^n ∧
      |(q : ℝ) - r n| ≤ 1 / ((b n : ℝ)+1) := by
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (max_lt (hp n)
      (show r n - 1 / ((b n : ℝ)+1) < r n from sub_lt_self _ (by positivity)))
    obtain ⟨hl, hr⟩ := max_lt_iff.mp hq
    refine ⟨q, ?_, ?_⟩
    · rw [← Rat.norm_cast_real, Real.norm_eq_abs, abs_of_pos hl]
      exact (hq'.trans (hu n)).le
    rw [abs_of_neg (sub_neg.mpr hq')]
    linarith
  choose q hq hclose using aux
  let x : ErdosSpace :=
    ⟨⟨fun n ↦ (q n : ℝ), memℓp_of_geometric_bound q hq⟩, fun n ↦ ⟨q n, rfl⟩⟩
  obtain ⟨n, hn⟩ := hb x
  exact (hclose n).not_gt hn

end TopologyByExample.MengerMore
