/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestLevels

/-!
# The diagonal and the other subsets of the square

Products of levels give a countable cover of the square by closed
discrete sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

theorem level_closed (n : ℕ) : IsClosed {x | D.level x = n} :=
  D.bounded_closed n fun _ h ↦ (show _ = n from h).le

theorem pair_discrete (a b : ℕ) :
    IsDiscrete ({x | D.level x = a} ×ˢ {y | D.level y = b}) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  obtain ⟨U, hu, hx'⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (D.level_discrete a) x hx
  obtain ⟨V, hv, hy'⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (D.level_discrete b) y hy
  refine ⟨_, hu.prod hv, ?_⟩
  rw [prod_inter_prod, hx', hy', singleton_prod_singleton]

theorem square_subset_gdelta (A : Set (D.Space × D.Space)) : IsGδ A := by
  let F (n : ℕ × ℕ) := ({x | D.level x = n.1} ×ˢ {y | D.level y = n.2}) \ A
  have he : A = ⋂ n, (F n)ᶜ := by
    ext x
    rw [mem_iInter]
    exact ⟨fun ha _ h ↦ h.2 ha, fun h ↦ Classical.byContradiction fun hn ↦
      h (D.level x.1, D.level x.2) ⟨⟨rfl, rfl⟩, hn⟩⟩
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n ↦ (isClosed_of_subset_discrete_closed
    (show F n ⊆ _ from sdiff_subset) (D.pair_discrete n.1 n.2)
    ((D.level_closed n.1).prod (D.level_closed n.2))).isOpen_compl

theorem diagonal : IsGδ (Set.diagonal D.Space) := D.square_subset_gdelta _

end TopologyByExample.FiniteTests.Data
