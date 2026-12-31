/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.SparseTwin062

/-!
# Neighbourhood assignments and closed countable sets

In a Lindelöf weak P-space any countable subcover by assigned open sets
has closed discrete centres. Adjoining isolated points preserves the
D-property when the old space is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If every countable subset is closed then it is also discrete. -/
theorem CountableSetsClosed.discrete [CountableSetsClosed X] {S : Set X}
    (hs : S.Countable) : IsDiscrete S := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro x hx
  refine ⟨(S \ {x})ᶜ, (out _ (hs.mono sdiff_subset)).isOpen_compl, ?_⟩
  ext y
  by_cases h : y = x
  · simp [h, hx]
  simp [h]

/-- Every Lindelöf space in which countable subsets are closed is a D-space. -/
theorem CountableSetsClosed.vanDouwen [CountableSetsClosed X] [LindelofSpace X] :
    VanDouwenDSpace X := by
  intro N hn
  obtain ⟨S, hs, hcover⟩ := isLindelof_univ.elim_countable_subcover N
    (fun x ↦ (hn x).2) (fun x _ ↦ mem_iUnion.mpr ⟨x, (hn x).1⟩)
  exact ⟨S, out _ hs, discrete hs, univ_subset_iff.mp hcover⟩

/-- A closed copy of a D-space with discrete complement makes the whole space a D-space. -/
theorem VanDouwenDSpace.of_discrete_compl {i : Y → X} (h : VanDouwenDSpace Y)
    (hi : IsClosedEmbedding i) (hd : IsDiscrete (range i)ᶜ) : VanDouwenDSpace X := by
  intro N hn
  obtain ⟨D, hc, hd', hcov⟩ := h (fun y ↦ i ⁻¹' N (i y))
    (fun y ↦ ⟨(hn _).1, (hn _).2.preimage hi.continuous⟩)
  let U := ⋃ x ∈ i '' D, N x
  have ho : IsOpen U := isOpen_biUnion fun x _ ↦ (hn x).2
  have hs : range i ⊆ U := by
    rintro _ ⟨y, rfl⟩
    obtain ⟨d, hD, hy⟩ := mem_iUnion₂.mp (show y ∈ ⋃ d ∈ D, i ⁻¹' N (i d) by
      rw [hcov]
      trivial)
    exact mem_iUnion₂.mpr ⟨i d, mem_image_of_mem _ hD, hy⟩
  have hcl := hi.isClosedMap D hc
  have hdis := hd'.image hi.isEmbedding.isInducing
  refine ⟨i '' D ∪ Uᶜ, hcl.union ho.isClosed_compl,
    hdis.union (hd.mono (compl_subset_compl.mpr hs)) hcl ho.isClosed_compl,
    eq_univ_of_forall fun x ↦ ?_⟩
  by_cases h : x ∈ U
  · obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨p, Or.inl hp, hx⟩
  · exact mem_iUnion₂.mpr ⟨x, Or.inr h, (hn x).1⟩

end TopologyByExample
