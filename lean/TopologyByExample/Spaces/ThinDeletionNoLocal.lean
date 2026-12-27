/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionShells
public import TopologyByExample.Spaces.ThinDeletionTransfers
public import TopologyByExample.Spaces.ThinDeletionFull
public import TopologyByExample.Spaces.ThinDeletionPatches
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Full deletions destroy local connectedness

Deleting the frontiers leaves clopen traces of shrinking
neighbourhoods. Their intersection is just the centre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [PerfectSpace X] [PolishSpace X]
  [Nonempty X] {κ : Cardinal.{0}}

theorem no_local (hk : 𝔠 ≤ κ) : ¬LocallyConnectedSpace (Space X κ) := by
  intro hl
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨V, ho, hx, he, hn⟩ := shells x
  let E := ⋃ n, frontier (V n)
  let p := toBase (J := ideal X κ)
  have hh : E ∈ ideal X κ := by
    refine full_mem (le_trans ?_ hk) hn
    simpa using (big_open isOpen_univ (univ_nonempty (α := X))).le
  have hxc : p.symm x ∈ (p ⁻¹' E)ᶜ := by
    intro h
    obtain ⟨n, he'⟩ := mem_iUnion.mp h
    rw [(ho n).frontier_eq] at he'
    exact he'.2 (hx n)
  obtain ⟨W, hw, hwo, hwx, hcon⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp hl
    _ _ ((isClosed_of_mem hh).isOpen_compl.mem_nhds hxc)
  have hs (n : ℕ) : p '' W ⊆ V n := by
    refine (hcon.2.image p continuous_toBase.continuousOn).subset_left_of_subset_union
      (ho n) isClosed_closure.isOpen_compl (disjoint_compl_right.mono_left subset_closure)
      ?_ ⟨x, ⟨_, hwx, rfl⟩, hx n⟩
    rintro _ ⟨y, hy, rfl⟩
    by_cases h : p y ∈ V n
    · exact .inl h
    refine .inr fun h' ↦ hw hy (mem_iUnion.mpr ⟨n, ?_⟩)
    rw [(ho n).frontier_eq]
    exact ⟨h', h⟩
  have heq : W = {p.symm x} := by
    refine Subset.antisymm (fun y hy ↦ p.injective ?_) (singleton_subset_iff.mpr hwx)
    exact he _ fun n ↦ hs n ⟨y, hy, rfl⟩
  exact crowded (κ := κ) (X := X) ⟨p.symm x, heq ▸ hwo⟩

end TopologyByExample.ThinDeletion
