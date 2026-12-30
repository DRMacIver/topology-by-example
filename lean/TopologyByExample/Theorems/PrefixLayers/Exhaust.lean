/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Separation.GDelta

/-!
# Increasing clopen exhaustions with a prescribed closed subset

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

variable [ZeroDimensionalSpace K]

/-- A clopen set between a compact set and an open neighbourhood. -/
theorem compact_clopen {C U : Set K} (hc : IsCompact C) (ho : IsOpen U) (hs : C ⊆ U) :
    ∃ V, IsClopen V ∧ C ⊆ V ∧ V ⊆ U := by
  choose V hv hm he using fun x : C ↦
    exists_isClopen_mem_of_isOpen ho (hs x.property)
  obtain ⟨s, h⟩ := hc.elim_finite_subcover V (fun x ↦ (hv x).isOpen)
    fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hm ⟨x, hx⟩⟩
  exact ⟨_, isClopen_biUnion_finset (fun x _ ↦ hv x), h,
    iUnion₂_subset fun x _ ↦ he x⟩

/-- Compact sets avoiding F are eventually included in this sequence.
Every term contains G and misses F. -/
theorem clopen_exhaust [CompactSpace K] [PerfectlyNormalSpace K] {F G : Set K}
    (hf : IsClosed F) (hg : IsClosed G) (hd : Disjoint F G) :
    ∃ E : ℕ → Set K, (∀ n, IsClopen (E n) ∧ G ⊆ E n ∧ E n ⊆ Fᶜ) ∧
      ∀ C : Set K, IsCompact C → C ⊆ Fᶜ → ∃ m, ∀ n ≥ m, C ⊆ E n := by
  obtain ⟨U, ho, he⟩ := (PerfectlyNormalSpace.closed_gdelta hf).eq_iInter_nat
  have hs (n) : G ∪ (U n)ᶜ ⊆ Fᶜ := by
    refine union_subset (fun _ hx ↦ disjoint_left.mp hd.symm hx) ?_
    exact compl_subset_compl.mpr (he.symm ▸ iInter_subset U n)
  choose V hv hh hV using fun n ↦ compact_clopen
    (hg.union (ho n).isClosed_compl).isCompact hf.isOpen_compl (hs n)
  let E (n : ℕ) := ⋃ j ∈ Finset.range (n + 1), V j
  have hc (n) : IsClopen (E n) := isClopen_biUnion_finset fun i _ ↦ hv i
  have hm : Monotone E := by
    intro n m h x hx
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨j, Finset.range_mono (Nat.succ_le_succ h) hj, hx⟩
  have hi (n) : V n ⊆ E n := fun _ hx ↦
    mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr (Nat.lt_succ_self _), hx⟩
  refine ⟨E, fun n ↦ ⟨hc n, (subset_union_left.trans (hh n)).trans (hi n),
    iUnion₂_subset fun i _ ↦ hV i⟩, fun C hC hsub ↦ ?_⟩
  have he' : C ⊆ ⋃ n, E n := by
    intro x hx
    obtain ⟨i, hxi⟩ := mem_iUnion.mp
      (show x ∈ ⋃ n, (U n)ᶜ by rw [← compl_iInter, ← he]; exact hsub hx)
    exact mem_iUnion.mpr ⟨i, hi i (hh i (Or.inr hxi))⟩
  obtain ⟨m, h⟩ := hC.elim_directed_cover E (fun n ↦ (hc n).isOpen) he' hm.directed_le
  exact ⟨m, fun _ hn ↦ h.trans (hm hn)⟩

end

end TopologyByExample.PrefixLayers
