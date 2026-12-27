/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceConvergence
public import Mathlib.Topology.LocallyFinite

/-!
# Infinite families of open sets

Choose an integer from each member. Either an integer is chosen
infinitely many times, or the chosen integers accumulate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology

variable {X I : Type} [TopologicalSpace X] (M : Data X)

theorem frequent_integer [Infinite I] (r : I → ℕ) :
    ∃ y : M.Space, ∀ V ∈ 𝓝 y, {i | added (r i) ∈ V}.Infinite := by
  rcases (range r).finite_or_infinite with hr | hr
  · by_contra! hn
    choose V hmem hv using fun n ↦ hn (added n)
    have hu : (⋃ n ∈ range r, {i | added (r i) ∈ V n}).Finite :=
      hr.biUnion fun n _ ↦ hv n
    have hV (n) : added n ∈ V n := mem_of_mem_nhds (hmem n)
    exact infinite_univ (hu.subset fun i _ ↦ mem_iUnion₂.mpr
      ⟨r i, mem_range_self i, hV (r i)⟩)
  obtain ⟨y, hy⟩ := M.accumulates _ hr
  refine ⟨y, fun V hv hi ↦ hy V hv ((hi.image r).subset ?_)⟩
  rintro _ ⟨⟨i, rfl⟩, hh⟩
  exact ⟨i, hh, rfl⟩

theorem frequent_open [Infinite I] (U : I → Set M.Space)
    (h : ∀ i, IsOpen (U i) ∧ (U i).Nonempty) :
    ∃ y : M.Space, ∀ V ∈ 𝓝 y, {i | (U i ∩ V).Nonempty}.Infinite := by
  have aux (i) : ∃ n, added n ∈ U i := by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := M.integers_dense.exists_mem_open (h i).1 (h i).2
    exact ⟨n, hn⟩
  choose r hr using aux
  obtain ⟨y, hy⟩ := M.frequent_integer r
  exact ⟨y, fun V hv ↦ (hy V hv).mono fun i hi ↦ ⟨added (r i), hr i, hi⟩⟩

theorem locally_finite (U : I → Set M.Space)
    (h : ∀ i, IsOpen (U i) ∧ (U i).Nonempty) (hl : LocallyFinite U) : Finite I := by
  by_contra! hi
  obtain ⟨y, hy⟩ := M.frequent_open U h
  obtain ⟨V, hv, hf⟩ := hl y
  exact hy V hv hf

end TopologyByExample.EscapingTraces.Data
