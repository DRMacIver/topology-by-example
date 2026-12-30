/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Filling
public import TopologyByExample.Theorems.HalfLineBridges.Perfect

/-!
# A threefold shrinking over zero-dimensional centres

The centre space supplies one disjoint family, and each circle
another. Gaps in the latter two families are filled using the
first. Thus no point belongs to four members of the final cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Layers

open Bands Circles

variable {X : Type} [TopologicalSpace X] (T : Layout X) [Countable T.leaf]

theorem centres (h : Realizes T) (h0 : CoveringDimLe X 0)
    {m : ℕ} {U : Fin m → Set (Space T)}
    (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ L : Layer U, L.Covers (range (embed T)) := by
  obtain ⟨V, hv, hs, hu, hord⟩ := h0 m (fun i ↦ embed T ⁻¹' U i)
    (fun i ↦ (ho i).preimage (embedding T h).continuous) (by
      rw [← preimage_iUnion, hc, preimage_univ])
  let L : Layer U := {
    piece i := interior (region T (V i)) ∩ U i
    opened i := isOpen_interior.inter (ho i)
    refines _ := inter_subset_right
    separate := by
      intro i j y hi hj
      obtain ⟨x, hx, hxy⟩ := interior_subset hi.1
      obtain ⟨z, hz, hzy⟩ := interior_subset hj.1
      have he := (ports T.leaf).unique hxy hzy
      subst z
      exact ncard_le_one_iff_subsingleton.mp (hord x) hx hz
  }
  refine ⟨L, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, V i by rw [hu]; exact mem_univ _)
  exact ⟨i, mem_interior_iff_mem_nhds.mpr (region_nhds T h ((hv i).mem_nhds hi)), hs i hi⟩

theorem upper [T1Space X] (h : Realizes T) (h0 : CoveringDimLe X 0) :
    CoveringDimLe (Space T) 2 := by
  have := t1 T
  have := Circles.compact
  intro m U ho hc
  obtain ⟨P, hp⟩ := centres T h h0 ho hc
  have hd := dense_ordinary T h
  obtain ⟨L, E, he, hs, hl⟩ := partial_cover (isCompact_range (open_blocks T).continuous)
    (ends hd (open_blocks T)) ho hc
  obtain ⟨M, F, hf, ht, hm⟩ := partial_cover (isCompact_range (open_bridges T).continuous)
    (ends hd (open_bridges T)) ho hc
  have hsub := union_subset hs ht
  obtain ⟨N, hn⟩ := fill (closed_centres T) (he.union hf)
    (fun y hy ↦ ⟨regular T h (hsub hy), (hsub hy).1⟩) ho hc hp
  refine combine L M N hl hm hn ?_
  intro y
  by_cases hy : y ∈ E ∪ F
  · exact .inr (.inr (.inr hy))
  rcases cases_cover T y with h' | h' | h'
  · exact .inr (.inr (.inl h'))
  · exact .inl ⟨h', fun hh ↦ hy (.inl hh)⟩
  exact .inr (.inl ⟨h', fun hh ↦ hy (.inr hh)⟩)

end Layers

end TopologyByExample.HalfLineBridges
