/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPSizes

/-!
# Sparse families of countable sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

variable {I : Type}

/-- The possible ranges of branches. -/
def candidates (I : Type) : Set (Set I) := {b | b.Countable ∧ b.Nonempty}

/-- Each countable set contains only countably many members of the family. -/
def Sparse (D : Set (Set I)) : Prop :=
  ∀ S : Set I, S.Countable → {b ∈ D | b ⊆ S}.Countable

/-- The parameter for the large examples. No cofinality requirement
is imposed on the sparse family. -/
def Principle : Prop :=
  ∃ I : Type, Infinite I ∧ ∃ D ⊆ candidates I, #I < #D ∧ Sparse D

/-- The union formulation of sparseness. -/
theorem sparse_iff {D : Set (Set I)} :
    Sparse D ↔ ∀ A ⊆ D, ¬A.Countable → ¬(⋃₀ A).Countable := by
  constructor
  · intro h A ha hn hc
    apply hn
    apply (h (⋃₀ A) hc).mono
    exact fun _ hb ↦ ⟨ha hb, subset_sUnion_of_mem hb⟩
  intro h S hs
  by_contra hn
  exact h _ (sep_subset D _) hn (hs.mono (sUnion_subset fun _ hb ↦ hb.2))

theorem uncountable_of_sparse [Infinite I] {D : Set (Set I)} (hs : Sparse D) (h : #I < #D) :
    Uncountable I := by
  apply not_countable_univ_iff.mp
  intro hc
  have hd : D.Countable := by
    apply (hs univ hc).mono
    exact fun _ hb ↦ ⟨hb, subset_univ _⟩
  exact h.not_ge (hd.le_aleph0.trans (aleph0_le_mk I))

end TopologyByExample.ThinBranch
