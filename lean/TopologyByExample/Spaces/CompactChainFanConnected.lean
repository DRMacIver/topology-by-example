/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactChainFan
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Connectedness of the chain fan

Successive blocks overlap at a marked point. The common tip lies in the
closure of every tail, so each tail with the tip is connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactChainFan

open Fan

variable {B : Type*} [TopologicalSpace B] [PreconnectedSpace B] {e : Ends B}

theorem tail_component {U : Set (Fan e)} (ht : tip ∈ U) (i N : ℕ)
    (hn : ∀ n ≥ N, ∀ x, block e i n x ∈ U) :
    ∀ n ≥ N, ∀ x, block e i n x ∈ connectedComponentIn U tip := by
  let S := fun k : ℕ ↦ range (block e i (N+k))
  have hs : IsPreconnected (⋃ k, S k) := by
    apply IsPreconnected.iUnion_of_chain (fun k ↦ isPreconnected_range (continuous_block _ _ _))
    intro k
    exact ⟨block e i (N+k) e.R, mem_range_self _, e.L, by simp [Nat.add_assoc]⟩
  have hc : tip ∈ closure (⋃ k, S k) := by
    refine mem_closure_iff.mpr fun V hv h ↦ ?_
    obtain ⟨M, hm⟩ := hv.2 h i
    exact ⟨_, hm (N+M) (by omega) e.L, mem_iUnion.mpr ⟨M, mem_range_self _⟩⟩
  have hp := hs.subset_closure (subset_insert tip _) (insert_subset hc subset_closure)
  have hu : insert tip (⋃ k, S k) ⊆ U := by
    refine insert_subset ht (iUnion_subset fun k ↦ range_subset_iff.mpr ?_)
    exact hn (N+k) (by omega)
  intro n h x
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  exact hp.subset_connectedComponentIn (mem_insert _ _) hu
    (mem_insert_of_mem _ (mem_iUnion.mpr ⟨k, mem_range_self x⟩))

instance : PreconnectedSpace (Fan e) := by
  apply preconnectedSpace_iff_univ.mpr
  have he : connectedComponentIn univ (tip : Fan e) = univ := by
    apply eq_univ_of_forall
    rintro (_ | ⟨i,n,x⟩)
    · exact mem_connectedComponentIn trivial
    simpa only [block_pt] using tail_component (e := e) (U := univ) trivial i 0
      (fun _ _ _ ↦ trivial) n (Nat.zero_le n) x.val
  exact he ▸ isPreconnected_connectedComponentIn

instance [LocallyConnectedSpace B] : LocallyConnectedSpace (Fan e) := by
  refine locallyConnectedSpace_iff_connectedComponentIn_open.mpr fun U ho x _ ↦
    ⟨fun i n ↦ isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_, fun ht i ↦ ?_⟩
  · have hm : y ∈ block e i n ⁻¹' U := connectedComponentIn_subset U x hy
    have hc := (ho.1 i n).connectedComponentIn (x := y)
    refine mem_of_superset (hc.mem_nhds (mem_connectedComponentIn hm)) ?_
    intro z hz
    change block e i n z ∈ connectedComponentIn U x
    rw [connectedComponentIn_eq hy]
    exact connectedComponentIn_mono _ (image_preimage_subset _ _)
      ((continuous_block e i n).continuousOn.mapsTo_connectedComponentIn hm hz)
  · have hu : tip ∈ U := connectedComponentIn_subset U x ht
    obtain ⟨N, hn⟩ := ho.2 hu i
    rw [connectedComponentIn_eq ht]
    exact ⟨N, tail_component hu i N hn⟩

end TopologyByExample.CompactChainFan
