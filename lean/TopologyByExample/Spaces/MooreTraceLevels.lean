/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceParent
public import TopologyByExample.Theorems.Develop

/-!
# Developments subordinate to a given base

A development can be taken inside any base. At stage n use
basic sets subordinate to each of the first n+1 original covers.
Choose the integer cutoffs for all these sets at the same time.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Topology

variable {X : Type} [TopologicalSpace X]

/-- A development by elements of the given base with cutoffs respecting
first parents in the earlier covers. -/
structure Levels (M : Data X) where
  /-- The covers. -/
  family : ℕ → Set M.base
  /-- Each point belongs to some member of each cover. -/
  cover : ∀ n (x : X), ∃ i ∈ family n, x ∈ i.val
  /-- Stars eventually refine any given neighbourhood. -/
  shrink : ∀ (x : X) U, U ∈ 𝓝 x → ∃ m, ∀ n ≥ m, ∀ i ∈ family n, x ∈ i.val → i.val ⊆ U
  /-- Cutoff used by a member at a given stage. -/
  cut : ℕ → M.base → ℕ
  /-- Each cutoff is at least the current stage. -/
  late : ∀ n i, n ≤ cut n i
  /-- The trimmed lift is contained in every untrimmed first parent. -/
  trim : ∀ n i, ∀ m < n, ∀ j, Parent (family m) i j → M.patch i (cut n i) ⊆ M.patch j 0

variable (M : Data X)

theorem levels [Develop.Developable X] : Nonempty M.Levels := by
  obtain ⟨V, ho, hs⟩ := Develop.Developable.out (X := X)
  let D (n : ℕ) := {i : M.base | ∀ m ≤ n, ∃ y, i.val ⊆ V m y}
  choose f hf hg using cutoff D
  refine ⟨D, ?_, ?_, f, hf, hg⟩
  · intro n x
    have hx : x ∈ ⋂ m ∈ Iic n, V m x := mem_iInter₂.mpr fun _ _ ↦ (ho _ x).2
    have hu : IsOpen (⋂ m ∈ Iic n, V m x) :=
      (finite_Iic n).isOpen_biInter fun m _ ↦ (ho m x).1
    obtain ⟨U, hU, hp, ht⟩ := M.basis.exists_subset_of_mem_open hx hu
    exact ⟨⟨U, hU⟩, fun m hm ↦ ⟨x, ht.trans (iInter₂_subset m hm)⟩, hp⟩
  intro x U hu
  obtain ⟨m, hm⟩ := hs x U hu
  refine ⟨m, fun n hn i hi hp ↦ ?_⟩
  obtain ⟨y, hy⟩ := hi m hn
  exact hy.trans (hm y (hy hp))

end TopologyByExample.MooreTraces.Data
