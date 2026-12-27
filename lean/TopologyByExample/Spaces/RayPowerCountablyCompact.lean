/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerBasis
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Countable compactness in closed-ray powers

When every countable set is bounded below, every sequence converges
to a common lower bound. Otherwise a coordinate yields a countable
cover by nested rays.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet Filter

variable {I A : Type} [LinearOrder A]

theorem sequence_limit (h : ∀ s : Set A, s.Countable → BddBelow s)
    (x : ℕ → Space I A) : ∃ y, Tendsto x atTop (𝓝 y) := by
  choose y hy using fun i ↦ h (range fun n ↦ ofUpperSet (x n i)) (countable_range _)
  refine ⟨fun i ↦ toUpperSet (y i), tendsto_def.mpr fun U hu ↦ ?_⟩
  obtain ⟨V, hs, ho, hv⟩ := mem_nhds_iff.mp hu
  exact mem_of_superset univ_mem fun n _ ↦
    hs (upper ho (fun i ↦ hy i (mem_range_self n)) hv)

theorem countably_compact (h : ∀ s : Set A, s.Countable → BddBelow s) :
    CountablyCompactSpace (Space I A) := by
  refine ⟨IsCountablyCompact.of_seq_clusterPt fun x _ ↦ ?_⟩
  obtain ⟨y, hy⟩ := sequence_limit h x
  exact ⟨y, mem_univ y, hy.mapClusterPt⟩

theorem lower_of_countably_compact [Nonempty I] [Nonempty A]
    (h : CountablyCompactSpace (Space I A)) (s : Set A) (hs : s.Countable) : BddBelow s := by
  obtain ⟨i⟩ := ‹Nonempty I›
  by_contra hu
  have hex (a : A) : ∃ b : s, b.val < a := by
    by_contra! h
    exact hu ⟨a, fun b hb ↦ h ⟨b, hb⟩⟩
  have := hs.to_subtype
  have : Nonempty s := ⟨(hex (Classical.arbitrary A)).choose⟩
  let U (b : s) := {x : Space I A | toUpperSet b.val ≤ x i}
  have hc : univ ⊆ ⋃ b, U b := by
    intro x _
    obtain ⟨b, hb⟩ := hex (ofUpperSet (x i))
    exact mem_iUnion.mpr ⟨b, hb.le⟩
  have hd : Directed (· ⊆ ·) U := by
    intro a b
    exact ⟨min a b, fun x hx ↦ (show (min a b).val ≤ a.val from min_le_left a b).trans hx,
      fun x hx ↦ (show (min a b).val ≤ b.val from min_le_right a b).trans hx⟩
  obtain ⟨b, hb⟩ := h.isCountablyCompact_univ.elim_directed_cover U
    (fun b ↦ coordinate i _) hc hd
  obtain ⟨c, hcb⟩ := hex b.val
  exact hcb.not_ge (hb (mem_univ fun _ ↦ toUpperSet c.val))

theorem countably_compact_iff [Nonempty I] [Nonempty A] :
    CountablyCompactSpace (Space I A) ↔ ∀ s : Set A, s.Countable → BddBelow s :=
  ⟨lower_of_countably_compact, countably_compact⟩

theorem sequentially_compact (h : ∀ s : Set A, s.Countable → BddBelow s) :
    SeqCompactSpace (Space I A) := by
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨y, hy⟩ := sequence_limit h x
  exact ⟨y, mem_univ y, id, strictMono_id, hy⟩

theorem sequentially_compact_iff [Nonempty I] [Nonempty A] :
    SeqCompactSpace (Space I A) ↔ ∀ s : Set A, s.Countable → BddBelow s :=
  ⟨fun _ ↦ lower_of_countably_compact (I := I) inferInstance, sequentially_compact⟩

end TopologyByExample.RayPowers
