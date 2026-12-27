/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceWitnesses
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.LocalProperties

/-!
# Escaping extensions of discrete spaces

The isolated integers leave a discrete remainder. Neighbourhoods of points
in that remainder can be taken countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Filter Topology Space

variable {X : Type} [TopologicalSpace X] [DiscreteTopology X] (M : Data X)

theorem simple_patch (p : M.Space) :
    ∃ U ∈ 𝓝 p, U ⊆ insert p (range added) := by
  cases p with
  | added n => exact ⟨_, (M.singleton_open n).mem_nhds rfl,
      singleton_subset_iff.mpr (mem_insert _ _)⟩
  | limit a =>
    refine ⟨_, (M.tail_open a 0).mem_nhds (limit_tail.mpr rfl), ?_⟩
    rintro (x | n | b) hp
    · exact (old_tail hp).elim
    · exact Or.inr (mem_range_self _)
    exact Or.inl (congrArg limit (limit_tail.mp hp))
  | old x =>
    obtain ⟨V, hv, hx, hs⟩ := M.core.basis.exists_subset_of_mem_open
      (mem_singleton x) (isOpen_discrete _)
    let i : M.core.base := ⟨V, hv⟩
    refine ⟨_, (M.patch_open i 0).mem_nhds (old_patch.mpr hx), ?_⟩
    rintro (y | n | a) hp
    · exact Or.inl (congrArg old (mem_singleton_iff.mp (hs (old_patch.mp hp))))
    · exact Or.inr (mem_range_self _)
    exact (misses_compact a isCompact_singleton (mem_of_superset (limit_patch.mp hp) hs)).elim

theorem locally_countable : LocallyCountableSpace M.Space := by
  constructor
  intro p
  obtain ⟨U, hu, hs⟩ := M.simple_patch p
  exact ⟨U, hu, ((countable_range _).insert p).mono hs⟩

theorem second_derivative : cbDerivedSetIter 2 (univ : Set M.Space) = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro p hp
  change p ∈ cbDerivedSet (cbDerivedSet univ) at hp
  obtain ⟨U, hu, hs⟩ := M.simple_patch p
  obtain ⟨y, hy, hd, hn⟩ := mem_closure_iff_nhds.mp hp.2 U hu
  obtain ⟨n, rfl⟩ := (hs hy).resolve_left hn
  obtain ⟨z, hz, _, hz'⟩ := mem_closure_iff_nhds.mp hd.2 _ ((M.singleton_open n).mem_nhds rfl)
  exact hz' hz

theorem finite_rank : FiniteCantorBendixsonRankSpace M.Space := ⟨2, M.second_derivative⟩

end TopologyByExample.EscapingTraces.Data
