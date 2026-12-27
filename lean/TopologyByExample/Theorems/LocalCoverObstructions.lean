/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofRemainders
import Mathlib.Tactic.TypeStar

/-!
# Disjoint families meeting every neighbourhood

A family of pairwise disjoint open sets which admits a closed transversal
inside every neighbourhood of a fixed point gives simultaneous tests
for local Lindelöfness and the local countable chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An uncountable family of disjoint open sets admitting a closed transversal
inside every neighbourhood rules out two local covering conditions. -/
theorem not_local_of_closed_transversals [Uncountable ι] (p : X) (V : ι → Set X)
    (ho : ∀ i, IsOpen (V i)) (hd : ∀ ⦃i j x⦄, x ∈ V i → x ∈ V j → i = j)
    (h : ∀ U, IsOpen U → p ∈ U → ∃ f : ι → X, IsClosed (range f) ∧
      ∀ i, f i ∈ U ∩ V i) :
    ¬ LocallyLindelofSpace X ∧ ¬ LocallyCCCSpace X := by
  constructor
  · intro hl
    obtain ⟨S, hs, hl'⟩ := hl.out p
    obtain ⟨U, hu, ho', hp⟩ := mem_nhds_iff.mp hs
    obtain ⟨f, hc, hf⟩ := h U ho' hp
    have hi : Injective f := fun i j he ↦ hd (he ▸ (hf i).2) (hf j).2
    have hr : range f ⊆ S := range_subset_iff.mpr fun i ↦ hu (hf i).1
    have hdis : IsDiscrete (range f) := by
      apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
      rintro _ ⟨i, rfl⟩
      refine ⟨_, ho i, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨(hf i).2, mem_range_self i⟩)⟩
      rintro _ ⟨hx, j, rfl⟩
      exact congrArg f (hd (hf j).2 hx)
    have hm := countable_of_discrete_lindelof (hl'.of_isClosed_subset hc hr) hdis
    exact not_countable_univ (by simpa only [preimage_range] using hm.preimage hi)
  intro hl
  obtain ⟨S, hs, hc⟩ := hl.out p
  obtain ⟨U, hu, ho', hp⟩ := mem_nhds_iff.mp hs
  obtain ⟨f, _, hf⟩ := h U ho' hp
  let W (i : ι) := (Subtype.val : S → X) ⁻¹' V i
  have hn (i : ι) : (W i).Nonempty := ⟨⟨f i, hu (hf i).1⟩, (hf i).2⟩
  have hi : Injective W := by
    intro i j he
    obtain ⟨x, hx⟩ := hn i
    exact hd (show x.val ∈ V i from hx) (show x ∈ W j from he ▸ hx)
  have hm := hc (range W) (forall_mem_range.mpr fun i ↦
    ⟨(ho i).preimage continuous_subtypeVal, hn i⟩) (by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
      exact disjoint_left.mpr fun x h₁ h₂ ↦ he (congrArg W (hd (i := i) (j := j)
        (x := x.val) h₁ h₂)))
  exact not_countable_univ (by simpa only [preimage_range] using hm.preimage hi)

end TopologyByExample
