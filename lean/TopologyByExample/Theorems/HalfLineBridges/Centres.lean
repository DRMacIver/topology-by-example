/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Recursion

/-!
# Recovering the scattered basis from the routes

A small interval about a new centre contains a tail on each arm and hence a
basis set of centres. Conversely every basic set is the full trace on the
centres of a route through that point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Supply

variable {X Y : Type} {T : Layout X} {P : Ports Y T.leaf} (D : Supply T P)

theorem tail_centres {x : X} (h : x ∉ T.leaf) (b : Bool) {U : Set Y}
    (hu : U ∈ ((Layout.arm h (D.older x) 0 b).path D.links).toLast) :
    ∃ n, ∀ m ≥ n, let i := Layout.slot b 0 m
      T.K (T.child x i).1 (T.child x i).2 ⊆ P.centre ⁻¹' U := by
  let A := Layout.arm h (D.older x) 0 b
  obtain ⟨n, hn⟩ := eventually_atTop.mp ((Route.series_toLast (A.chained D.links)).mp hu).2
  refine ⟨n, fun m hm y hy ↦ ?_⟩
  have hv : y ∈ (A.piece m).set := by
    simp only [A, Layout.arm, Layout.part_set]
    exact hy
  apply hn m hm
  rw [Ports.Arm.steps, Ports.Tile.step_track]
  exact Or.inl ((A.piece m).tile.covers y hv)

theorem centres_subset {x : X} {U : Set Y} (hu : U ∈ D.atCentre x) :
    ∃ k, T.K x k ⊆ P.centre ⁻¹' U := by
  have hx : P.centre x ∈ U := by
    rw [← D.centre x 0]
    change (1 / 2 : ℝ) ∈ (D.tiles x 0).path.run ⁻¹' U
    exact mem_of_mem_nhds hu
  by_cases h : x ∈ T.leaf
  · exact ⟨0, by rw [T.single x h]; exact singleton_subset_iff.mpr hx⟩
  unfold atCentre at hu
  rw [D.tiles_branch h, Ports.Pair.middle_filter, mem_sup] at hu
  obtain ⟨i, hi⟩ := D.tail_centres h false hu.1
  obtain ⟨j, hj⟩ := D.tail_centres h true hu.2
  refine ⟨2 * max i j, fun y hy ↦ ?_⟩
  rcases (T.tail x h _ _).mp hy with rfl | ⟨m, hm, hw⟩
  · exact hx
  rcases Layout.slot_cover (Nat.zero_le m) with ⟨n, rfl⟩ | ⟨n, rfl⟩
  · exact hi n ((le_max_left _ _).trans (Layout.slot_index hm)) hw
  exact hj n ((le_max_right _ _).trans (Layout.slot_index hm)) hw

theorem track_mem (x : X) (k : ℕ) : (D.tiles x k).path.track ∈ D.atCentre x := by
  rw [← D.centre_filter x k]
  exact image_mem_map (Icc_mem_nhds Route.left_pos Route.right_pos)

theorem basis (x : X) :
    (comap P.centre (D.atCentre x)).HasBasis (fun _ : ℕ ↦ True) (T.K x) := by
  refine ⟨fun U ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨V, hv, h⟩
    obtain ⟨k, hk⟩ := D.centres_subset hv
    exact ⟨k, trivial, hk.trans h⟩
  rintro ⟨k, -, hk⟩
  exact ⟨_, D.track_mem x k, fun y hy ↦ hk (((D.tiles x k).trace y).mp hy)⟩

end Supply

end TopologyByExample.HalfLineBridges
