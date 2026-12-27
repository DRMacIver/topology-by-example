/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphLocalCount
public import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Compact stars

A star is compact exactly when every later star omits only finitely
many of its edges. It is then countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Topology TopologicalSpace Space

variable {V : Type} (A : Data V)

/-- At each vertex, sufficiently late stars have finite differences. -/
def FiniteLayers : Prop := ∀ x, ∃ k, ∀ n, (A.star x k \ A.star x n).Finite

theorem compact_star_iff (x : V) (k : ℕ) :
    IsCompact (A.star x k) ↔ ∀ n, (A.star x k \ A.star x n).Finite := by
  classical
  constructor
  · intro h n
    have hc : IsCompact (A.star x k \ A.star x n) :=
      h.inter_right (A.isOpen_star x n).isClosed_compl
    apply hc.finite
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro (y | e) hp
    · exact (hp.2 (vertex_mem_star.mpr (vertex_mem_star.mp hp.1))).elim
    exact ⟨_, A.isOpen_edge e, inter_eq_left.mpr (singleton_subset_iff.mpr hp)⟩
  intro hf
  apply isCompact_of_finite_subcover
  intro ι U hu h
  obtain ⟨i, hi⟩ := mem_iUnion.mp (h (vertex_mem_star.mpr rfl))
  obtain ⟨n, hn⟩ := star_of_open (hu i) hi
  obtain ⟨F, hF⟩ := (hf n).isCompact.elim_finite_subcover U hu (sdiff_subset.trans h)
  refine ⟨insert i F, fun p hp ↦ ?_⟩
  by_cases ht : p ∈ A.star x n
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hn ht⟩
  obtain ⟨j, hj, hq⟩ := mem_iUnion₂.mp (hF ⟨hp, ht⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hq⟩

theorem weaklyLocallyCompact_iff :
    WeaklyLocallyCompactSpace A.Space ↔ A.FiniteLayers := by
  constructor
  · intro _ x
    obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds (vertex x : A.Space)
    obtain ⟨W, hs, hw, hp⟩ := mem_nhds_iff.mp hk
    obtain ⟨k, h⟩ := star_of_open hw hp
    exact ⟨k, (A.compact_star_iff x k).mp
      (hc.of_isClosed_subset (A.isClopen_star x k).isClosed (h.trans hs))⟩
  intro h
  constructor
  rintro (x | e)
  · obtain ⟨k, hk⟩ := h x
    exact ⟨_, (A.compact_star_iff x k).mpr hk,
      (A.isOpen_star x k).mem_nhds (vertex_mem_star.mpr rfl)⟩
  exact ⟨_, isCompact_singleton, (A.isOpen_edge e).mem_nhds rfl⟩

theorem locallyCompact_iff :
    LocallyCompactSpace A.Space ↔ A.FiniteLayers := by
  refine ⟨fun _ ↦ A.weaklyLocallyCompact_iff.mp inferInstance, fun h ↦ ?_⟩
  have := A.weaklyLocallyCompact_iff.mpr h
  infer_instance

theorem locallyCountable_of_weaklyLocallyCompact (h : WeaklyLocallyCompactSpace A.Space) :
    LocallyCountableSpace A.Space := by
  apply A.locallyCountable_iff.mpr
  intro x
  obtain ⟨k, hk⟩ := A.weaklyLocallyCompact_iff.mp h x
  refine ⟨k, ((countable_iUnion fun n ↦ (hk n).countable).insert (vertex x)).mono ?_⟩
  rintro (y | e) hp
  · exact Or.inl (congrArg vertex (vertex_mem_star.mp hp))
  exact Or.inr (mem_iUnion.mpr ⟨e.level + 1, hp, fun ht ↦
    Nat.not_succ_le_self _ (Edge.le_level (edge_mem_star.mp ht))⟩)

end TopologyByExample.MooreGraphs.Data
