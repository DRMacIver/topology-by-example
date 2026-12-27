/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceAvoidance
public import TopologyByExample.Spaces.MooreTraceLevels

/-!
# Developing covers that miss the escaping ultrafilters

Refine the development and the avoiding covers simultaneously.
Use the cutoffs associated with first containing members in
earlier covers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Filter Topology

variable {X : Type} [TopologicalSpace X] {M : Data X}

theorem levels [Develop.Developable X] (h : M.Avoidance) :
    ∃ D : M.core.Levels, ∀ a : Subtype M.Escapes, ∃ r, ∀ n ≥ r,
      ∀ i ∈ D.family n, i.val ∉ M.point a.val := by
  obtain ⟨V, hv, hs⟩ := Develop.Developable.out (X := X)
  obtain ⟨W, hw, ha⟩ := h
  let D (n : ℕ) := {i : M.core.base | ∀ m ≤ n, ∃ y, i.val ⊆ V m y ∩ W m y}
  choose f hf hg using MooreTraces.Data.cutoff D
  refine ⟨⟨D, ?_, ?_, f, hf, hg⟩, ?_⟩
  · intro n x
    have hx : x ∈ ⋂ m ∈ Iic n, V m x ∩ W m x :=
      mem_iInter₂.mpr fun m _ ↦ ⟨(hv m x).2, (hw m x).2⟩
    have hu : IsOpen (⋂ m ∈ Iic n, V m x ∩ W m x) :=
      (finite_Iic n).isOpen_biInter fun m _ ↦ (hv m x).1.inter (hw m x).1
    obtain ⟨U, hU, hp, ht⟩ := M.core.basis.exists_subset_of_mem_open hx hu
    exact ⟨⟨U, hU⟩, fun m hm ↦ ⟨x, ht.trans (iInter₂_subset m hm)⟩, hp⟩
  · intro x U hu
    obtain ⟨m, hm⟩ := hs x U hu
    refine ⟨m, fun n hn i hi hp ↦ ?_⟩
    obtain ⟨y, hy⟩ := hi m hn
    exact (hy.trans inter_subset_left).trans (hm y (hy hp).1)
  intro a
  obtain ⟨r, hr⟩ := ha a
  refine ⟨r, fun n hn i hi hp ↦ ?_⟩
  obtain ⟨y, hy⟩ := hi r hn
  exact hr y (mem_of_superset hp (hy.trans inter_subset_right))

end TopologyByExample.EscapingTraces.Data
