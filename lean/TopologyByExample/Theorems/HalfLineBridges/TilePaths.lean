/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.PathCore

/-!
# Paths from centres to their two marks

The one-sided filters prescribed at the endpoints of a tile
give continuity there. Restriction gives injective paths from
the centre to either mark.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- The curve through the basic neighbourhood of x, on the final carrier. -/
abbrev path (x : X) (k : ℕ) : Route (Space T) := ((supply T).tiles x k).path

/-- Left mark of a tile. -/
abbrev beginAt (x : X) (k : ℕ) := ((supply T).tiles x k).source

/-- Right mark of a tile. -/
abbrev endAt (x : X) (k : ℕ) := ((supply T).tiles x k).target

theorem path_continuous (x : X) (k : ℕ) : ContinuousOn (path T x k).run (Icc 0 1) := by
  let t := (supply T).tiles x k
  let G := atlas (supply T).atCentre
  intro u hu
  rw [ContinuousWithinAt, nhds_eq]
  change map t.path.run (𝓝[Icc 0 1] u) ≤ G (t.path.run u)
  rcases hu.1.eq_or_lt with he | hl
  · subst u
    refine (map_mono (nhdsWithin_mono _ Icc_subset_Ici_self)).trans ?_
    change t.path.fromFirst ≤ G t.path.first
    unfold G
    rw [t.starts, t.first, ← (fits T).mark]
    exact le_sup_left
  rcases hu.2.eq_or_lt with he | hr
  · subst u
    refine (map_mono (nhdsWithin_mono _ Icc_subset_Iic_self)).trans ?_
    change t.path.toLast ≤ G t.path.last
    unfold G
    rw [t.ends, t.last, ← (fits T).mark]
    exact le_sup_left
  exact (map_mono nhdsWithin_le_nhds).trans_eq
    ((supply T).follows (fits T) x k u ⟨hl, hr⟩)

theorem mark_left (x : X) (k : ℕ) : Passage (embed T x)
    (blocks T (block (beginAt T x k, false) 1)) (path T x k).track := by
  have hm : embed T x ∈ (path T x k).track :=
    ⟨1 / 2, ⟨Route.left_pos.le, Route.right_pos.le⟩, (supply T).centre x k⟩
  refine subroute (path_continuous T x k) hm ?_ (fun e ↦ leaf_out T x ⟨_, e.symm⟩)
  exact ⟨0, left_mem_Icc.mpr zero_le_one, ((supply T).tiles x k).first⟩

theorem mark_right (x : X) (k : ℕ) : Passage (embed T x)
    (blocks T (block (endAt T x k, true) 1)) (path T x k).track := by
  have hm : embed T x ∈ (path T x k).track :=
    ⟨1 / 2, ⟨Route.left_pos.le, Route.right_pos.le⟩, (supply T).centre x k⟩
  refine subroute (path_continuous T x k) hm ?_ (fun e ↦ leaf_out T x ⟨_, e.symm⟩)
  exact ⟨1, right_mem_Icc.mpr zero_le_one, ((supply T).tiles x k).last⟩

end Paths

end TopologyByExample.HalfLineBridges
