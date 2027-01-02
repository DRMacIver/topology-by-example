/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Profiles
public import TopologyByExample.Theorems.ScottGames.ScottGame.LuzinExample

/-!
# The four nonsober locally compact examples from a Luzin set

Here a Luzin set of any uncountable cardinality suffices, even when
the continuum hypothesis fails. The two end point operations preserve
the point game and keep the old obstruction to sobriety.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open TopologyByExample.SetTheory TopologyByExample.ScottGame
open TopologyByExample.SequentialScott.Tokens

namespace TopologyByExample.WAnchors.Profiles

private theorem not_compact (G : Grid OmegaOne) : ¬CompactSpace (X G) := by
  intro hc
  let U (s : ℚ) := {x : X G | s < x.ht}
  have hU : univ ⊆ ⋃ s, U s := by
    intro x _
    obtain ⟨s, hs⟩ := exists_lt x.ht
    exact mem_iUnion.mpr ⟨s, hs⟩
  have hd : Directed (· ⊆ ·) U :=
    fun i j ↦ ⟨min i j, fun _ h ↦ (min_le_left i j).trans_lt h,
      fun _ h ↦ (min_le_right i j).trans_lt h⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_directed_cover U (fun t ↦ open_height t) hU hd
  exact lt_irrefl s (hs (mem_univ (peak G s)))

/-- Compactness and Baireness can be assigned independently. -/
theorem four_grid (G : Grid OmegaOne) (hw : WSpace (X G))
    (compact baire : Prop) :
    ∃ (B : Type) (_ : TopologicalSpace B), ExampleAt B compact baire := by
  classical
  have h₀ : ExampleAt (X G) False False :=
    ⟨inferInstance, inferInstance, inferInstance, hw, inferInstance, inferInstance,
      not_sober G, iff_false_intro (not_compact _), iff_false_intro (not_baire G)⟩
  have h₁ : ExampleAt (WithLeast (X G)) True False :=
    ⟨inferInstance, inferInstance, Add.lc_open fun _ ↦ isOpen_univ,
      Add.win_open hw fun _ ↦ isOpen_univ, inferInstance, inferInstance,
      least_nonsober (not_sober G), iff_true_intro least_compact,
      iff_false_intro (least_nonbaire (not_baire G))⟩
  rcases Classical.propComplete compact with rfl | rfl <;>
    rcases Classical.propComplete baire with rfl | rfl
  · exact ⟨_, _, cap h₁⟩
  · exact ⟨_, _, h₁⟩
  · exact ⟨_, _, cap h₀⟩
  exact ⟨_, _, h₀⟩

/-- A Luzin set suffices to supply the grid. -/
theorem four_luzin (hl : ExistsLuzinSet) (compact baire : Prop) :
    ∃ (B : Type) (_ : TopologicalSpace B), ExampleAt B compact baire := by
  let := sparseOmega hl
  exact four_grid Luzin.grid Luzin.win compact baire

end TopologyByExample.WAnchors.Profiles
