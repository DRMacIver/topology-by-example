/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic

/-!
# A cylinder assembled from winding panels

The reciprocal height intervals accumulate at the bottom circle. Across strip number `n`, each
panel moves forward by two angular mesh intervals. Its two boundary intervals have full mesh
width, and its angular slices at intermediate heights are slightly narrower.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

/-- Angular coordinate, measured in turns. -/
abbrev Angle := AddCircle (1 : ℝ)

/-- Height from the upper to the lower seam of a strip. -/
noncomputable def height (n : ℕ) (v : I) : I :=
  ⟨1 / ((n : ℝ) + 1 + v), by
    have hv := v.property.1
    exact ⟨by positivity, (div_le_one (by positivity)).2
      (by linarith [Nat.cast_nonneg (α := ℝ) n])⟩⟩

/-- The height of the upper seam of a strip. -/
noncomputable def seam (n : ℕ) : I := height n 0

/-- The lower seam of one strip is the upper seam of the next. -/
theorem height_one (n : ℕ) : height n 1 = seam (n + 1) := by
  ext
  simp [height, seam, add_assoc]

/-- Heights in a strip decrease continuously. -/
theorem continuous_height (n : ℕ) : Continuous (height n) := by
  apply Continuous.subtype_mk
  exact continuous_const.div (continuous_const.add continuous_subtypeVal)
    (fun v ↦ ne_of_gt (by have := v.property.1; positivity))

/-- Heights distinguish all parameters in a strip. -/
theorem strictAnti_height (n : ℕ) : StrictAnti (height n) := by
  intro a b hab
  change 1 / _ < 1 / _
  apply one_div_lt_one_div_of_lt (by have := a.property.1; positivity)
  linarith [show (a : ℝ) < b from hab]

/-- The first seam is at the top of the cylinder. -/
theorem seam_zero : seam 0 = 1 := by ext; norm_num [seam, height]

/-- Successive seam heights strictly decrease. -/
theorem strictAnti_seam : StrictAnti seam := by
  apply strictAnti_nat_of_succ_lt
  intro n
  rw [← height_one]
  exact strictAnti_height n (by exact zero_lt_one : (0 : I) < 1)

/-- Strip heights tend to zero. -/
theorem tendsto_seam : Tendsto seam atTop (𝓝 0) := by
  apply tendsto_subtype_rng.mpr
  simpa [seam, height] using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))

/-- Margin on each side of a panel's angular interval. -/
noncomputable def margin (v : I) : ℝ := (v : ℝ) * (1 - v) / 4

/-- Affine parametrization of the angular interval after removing its two margins. -/
noncomputable def offset (v z : I) : ℝ := margin v + (1 - 2 * margin v) * z

/-- The panel angle stays between its two grid boundaries. -/
theorem offset_bounds (v z : I) : margin v ≤ offset v z ∧ offset v z ≤ 1 - margin v := by
  have hv := v.property
  have hz := z.property
  have hm : 0 ≤ 1 - 2 * margin v := by
    dsimp [margin]
    nlinarith [sq_nonneg ((v : ℝ) - 1 / 2)]
  exact ⟨le_add_of_nonneg_right (mul_nonneg hm hz.1), by
    dsimp [offset]
    linarith [mul_le_mul_of_nonneg_left hz.2 hm]⟩

/-- Points of the rectangular panel indexed by an angular grid interval. -/
noncomputable def point (n : ℕ) (i : Fin (n + 1)) (q : I × I) : I × Angle :=
  (height n q.1, ((((i.val : ℝ) + 2 * q.1 + offset q.1 q.2) / ((n : ℝ) + 1) : ℝ) : Angle))

/-- Each parametrized panel is a continuous image of the square. -/
theorem continuous_point (n : ℕ) (i : Fin (n + 1)) : Continuous (point n i) := by
  apply (continuous_height n |>.comp continuous_fst).prodMk
  apply (AddCircle.continuous_mk' (1 : ℝ)).comp
  dsimp [point, offset, margin, Function.comp_def]
  fun_prop

/-- The closed panel traced out by a square of parameters. -/
noncomputable def panel (n : ℕ) (i : Fin (n + 1)) : Set (I × Angle) := range (point n i)

/-- The winding space, including the whole limiting circle. -/
def spaceSet : Set (I × Angle) := {p | p.1 = 0 ∨ ∃ n i, p ∈ panel n i}

/-- Every panel is compact. -/
theorem compact_panel (n : ℕ) (i : Fin (n + 1)) : IsCompact (panel n i) :=
  isCompact_range (continuous_point n i)

/-- Every panel is connected. -/
theorem connected_panel (n : ℕ) (i : Fin (n + 1)) : IsConnected (panel n i) :=
  isConnected_range (continuous_point n i)

/-- A panel belongs to the winding space. -/
theorem panel_subset (n : ℕ) (i : Fin (n + 1)) : panel n i ⊆ spaceSet :=
  fun _ h ↦ Or.inr ⟨n, i, h⟩

/-- Every point in a panel lies between its two seams. -/
theorem panel_height {n : ℕ} {i : Fin (n + 1)} {p : I × Angle} (hp : p ∈ panel n i) :
    seam (n + 1) ≤ p.1 ∧ p.1 ≤ seam n := by
  obtain ⟨⟨v, z⟩, rfl⟩ := hp
  exact ⟨height_one n ▸ (strictAnti_height n).antitone v.property.2,
    (strictAnti_height n).antitone v.property.1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1672
