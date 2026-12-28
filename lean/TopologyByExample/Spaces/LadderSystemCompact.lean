/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemTopology
public import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Compact sets in a ladder space

Compact sets are exactly the closed sets supported by finitely
many ladders and finitely many extra nodes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Data

open Set Topology TopologicalSpace Filter Space

variable {I N : Type} (A : Data I N)

theorem tendsto (i : I) :
    Tendsto (fun n ↦ node (A.s i n)) atTop (𝓝 (tip i : A.Space)) := by
  intro U hU
  obtain ⟨V, hv, ho, hi⟩ := mem_nhds_iff.mp hU
  obtain ⟨k, hk⟩ := basic_of_open ho hi
  exact mem_atTop_sets.mpr ⟨k, fun n hn ↦ hv (hk (node_mem_basic.mpr ⟨n, hn, rfl⟩))⟩

theorem isCompact_basic (i : I) (k : ℕ) : IsCompact (A.basic i k) := by
  refine (A.tendsto i).isCompact_insert_range.of_isClosed_subset
    (A.isClopen_basic i k).isClosed ?_
  rintro (j | u) hp
  · exact .inl (congrArg tip (tip_mem_basic.mp hp))
  obtain ⟨n, _, rfl⟩ := node_mem_basic.mp hp
  exact .inr (mem_range_self n)

theorem isCompact_cell (k : ℕ) (p : A.Space) : IsCompact (A.cell k p) := by
  cases p with
  | tip i => exact A.isCompact_basic i k
  | node u => exact isCompact_singleton

instance : LocallyCompactSpace A.Space := by
  have : WeaklyLocallyCompactSpace A.Space :=
    ⟨fun p ↦ ⟨_, A.isCompact_cell 0 p,
      (A.cell_open 0 p).1.mem_nhds (A.cell_open 0 p).2⟩⟩
  infer_instance

theorem isCompact_iff (K : Set A.Space) :
    IsCompact K ↔ IsClosed K ∧ ∃ F : Finset A.Space, K ⊆ ⋃ p ∈ F, A.cell 0 p := by
  constructor
  · intro h
    exact ⟨h.isClosed, h.elim_finite_subcover _ (fun p ↦ (A.cell_open 0 p).1)
      fun p _ ↦ mem_iUnion.mpr ⟨p, (A.cell_open 0 p).2⟩⟩
  rintro ⟨hc, F, hf⟩
  exact (F.finite_toSet.isCompact_biUnion fun p _ ↦ A.isCompact_cell 0 p).of_isClosed_subset hc hf

theorem not_compact [Infinite I] : ¬CompactSpace A.Space := by
  intro _
  have ht : A.tips.Finite := A.isClosed_tips.isCompact.finite A.isDiscrete_tips
  exact infinite_range_of_injective (show Function.Injective (tip : I → A.Space) from
    fun _ _ h ↦ tip.inj h) ht

end TopologyByExample.LadderSystems.Data
