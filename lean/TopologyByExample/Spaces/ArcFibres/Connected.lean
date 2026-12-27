/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Lifts
public import TopologyByExample.Spaces.ArcFibres.Detect

/-!
# The levels are continua

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval

theorem dist_of_level {t : I} {x : Space} (hx : x ∈ level t) (n) :
    dist (coord n x) t ≤ 2 * radius n := by
  rw [← show height x = t from hx]
  exact dist_height x n

theorem coord_level (t : I) (k : ℕ) : IsPreconnected (coord k '' level t) := by
  rw [isPreconnected_iff_ordConnected, ordConnected_iff_uIcc_subset]
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ z hz
  let A := {w : Space | coord k w = z}
  have hc : IsCompact A := (isClosed_eq (coord k).continuous continuous_const).isCompact
  suffices ∃ w ∈ A, height w = t by
    obtain ⟨w, hw, he⟩ := this
    exact ⟨w, he, hw⟩
  apply level_of_approx hc
  filter_upwards [eventually_ge_atTop k] with n hn
  rw [← prev_coord hn x, ← prev_coord hn y] at hz
  obtain ⟨a, ha, he⟩ := intermediate_value_uIcc ((stage n).prev k).continuous.continuousOn hz
  obtain ⟨w, hw⟩ := onto n a
  refine ⟨w, ?_, ?_⟩
  · change coord k w = z
    rw [← prev_coord hn w, hw, he]
  · rw [hw]
    exact dist_between ha (dist_of_level hx _) (dist_of_level hy _)

theorem level_connected (t : I) : IsConnected (level t) :=
  ⟨(level_nontrivial t).nonempty, preconnected_of_images (compact_level t) (coord_level t)⟩

end TopologyByExample.ArcFibres
