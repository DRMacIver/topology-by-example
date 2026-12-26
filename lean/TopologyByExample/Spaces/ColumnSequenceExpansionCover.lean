/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle004

/-!
# Metrization from countably many locally finite expansions

Intersect local bases with the open expansions. At each fixed stage and
for each piece of the cover the resulting family is locally finite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences

open Set Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X]

/-- Locally finite open neighbourhoods indexed by the points of a set. -/
def LocallyExpanded (E : Set X) : Prop :=
  ∃ U : E → Set X, (∀ p, IsOpen (U p) ∧ p.val ∈ U p) ∧ LocallyFinite U

/-- A first countable regular T₀ space covered by countably many subsets
with locally finite open expansions is metrizable. -/
theorem metrizable_of_expansion_cover [T0Space X] [RegularSpace X]
    [FirstCountableTopology X] {J : Type} [Countable J] [Nonempty J]
    (D : J → Set X) (hc : ∀ x, ∃ j, x ∈ D j) (h : ∀ j, LocallyExpanded (D j)) :
    MetrizableSpace X := by
  choose U ho hl using h
  choose V hv hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  let W (a : J × ℕ) (p : D a.1) := U a.1 p ∩ V p.val a.2
  obtain ⟨e, he⟩ := exists_surjective_nat (J × ℕ)
  let B (n : ℕ) := range (W (e n))
  have hf (n : ℕ) : LocallyFinite ((↑) : B n → Set X) :=
    ((hl (e n).1).subset (g := W (e n)) fun _ ↦ inter_subset_left).on_range
  have ht : IsTopologicalBasis (⋃ n, B n) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · intro s hs
      obtain ⟨n, p, rfl⟩ := mem_iUnion.mp hs
      exact (ho _ p).1.inter (hv _ _).2
    intro x s hx hs
    obtain ⟨j, hj⟩ := hc x
    obtain ⟨k, _, hk⟩ := (hb x).toHasBasis.mem_iff.mp (hs.mem_nhds hx)
    obtain ⟨n, hn⟩ := he (j, k)
    refine ⟨W (j, k) ⟨x, hj⟩, mem_iUnion.mpr ⟨n, ?_⟩,
      ⟨(ho j ⟨x, hj⟩).2, (hv x k).1⟩, inter_subset_right.trans hk⟩
    change _ ∈ range (W (e n))
    rw [hn]
    exact mem_range_self _
  have : SigmaLocallyFiniteBase X := ⟨B, ht, hf⟩
  exact metrizableSpace_of_sigmaLocallyFiniteBase

end TopologyByExample.ColumnSequences
