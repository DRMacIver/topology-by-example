/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceTails
public import TopologyByExample.Spaces.EscapingTraceEmbedding
public import TopologyByExample.Theorems.LocalHomotopy

/-!
# Separating extra points by clopens

Only the old copy can support nontrivial connected subsets. The density of
the integers ensures that no connected neighbourhood exists at an old point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Topology Filter Space

variable {X : Type} [TopologicalSpace X] {M : Data X}

theorem separate_new {p q : M.Space} (hn : p ∉ range old) (hne : p ≠ q) :
    ∃ U : Set M.Space, IsClopen U ∧ p ∈ U ∧ q ∉ U := by
  cases p with
  | old x => exact (hn (mem_range_self _)).elim
  | added n => exact ⟨_, ⟨M.singleton_closed n, M.singleton_open n⟩, rfl, hne.symm⟩
  | limit a =>
    cases q with
    | old x => exact ⟨_, M.tail_clopen a 0, limit_tail.mpr rfl, id⟩
    | added n =>
      exact ⟨_, M.tail_clopen a (n + 1), limit_tail.mpr rfl, fun h ↦ Nat.not_succ_le_self n h.2⟩
    | limit b =>
      exact ⟨_, M.tail_clopen a 0, limit_tail.mpr rfl,
        fun h ↦ hne (congrArg limit (limit_tail.mp h).symm)⟩

theorem new_subsingleton {S : Set M.Space} (hs : IsPreconnected S)
    {p : M.Space} (hp : p ∈ S) (hn : p ∉ range old) : S ⊆ {p} := by
  intro q hq
  by_contra h
  obtain ⟨U, hu, hx, hy⟩ := separate_new hn (Ne.symm h)
  exact hy (hs.subset_isClopen hu ⟨p, hp, hx⟩ hq)

theorem subset_old {S : Set M.Space} (hs : IsPreconnected S) {x : X}
    (hx : old x ∈ S) : S ⊆ range old := by
  intro p hp
  by_contra h
  exact h ⟨x, new_subsingleton hs hp h hx⟩

variable (M)

theorem not_open_components : ¬LocalHomotopy.OpenComponents M.Space := by
  intro h
  obtain ⟨i, _⟩ := M.meets univ infinite_univ
  obtain ⟨x, _⟩ := Filter.nonempty_of_mem
    (show Set.univ ∈ (M.point i : Filter X) from univ_mem)
  have hs := (LocalHomotopy.components_iff.mp h (old x)).mem_nhds mem_connectedComponent
  obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff_nhds.mp (M.integers_dense (old x)) _ hs
  obtain ⟨_, he⟩ := subset_old isPreconnected_connectedComponent mem_connectedComponent hy
  cases he

end TopologyByExample.EscapingTraces.Data
