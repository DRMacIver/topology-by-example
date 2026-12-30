/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Cocardinal
public import TopologyByExample.Theorems.FilterWords.Intersections
public import TopologyByExample.Theorems.FilterWords.Compact

/-!
# The filter dual to countable closures

On an uncountable separable alphabet, a countable dense set is
positive for the ideal of sets with countable closure. Sequential
compactness of the alphabet prevents sequences from tending to
the dual filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- Uncountability makes any filter of cocountable sets countably centred. -/
theorem countably_centred [Uncountable ι] (h : cocountable ≤ F) :
    CountablyCentred F := by
  intro U hu
  by_contra! hn
  refine not_countable_univ (α := ι) ((countable_iUnion fun i ↦
    mem_cocountable.mp (h (hu i))).mono fun a _ ↦ ?_)
  exact mem_iUnion.mpr (hn a)

/-- The filter whose members omit a set with countable closure. -/
def countableClosure (ι : Type) [TopologicalSpace ι] : Filter ι where
  sets := {S | (closure Sᶜ).Countable}
  univ_sets := by simp
  sets_of_superset h hs := h.mono (closure_mono (compl_subset_compl.mpr hs))
  inter_sets := by
    intro S T hs ht
    change (closure (S ∩ T)ᶜ).Countable
    rw [compl_inter,closure_union]
    exact hs.union ht

namespace CountableClosure

variable [TopologicalSpace ι]

/-- A filter member has countable complement. -/
theorem cocountable_le : cocountable ≤ countableClosure ι :=
  fun _ h ↦ mem_cocountable.mpr (h.mono subset_closure)

/-- This is a proper filter on any uncountable alphabet. -/
instance [Uncountable ι] : (countableClosure ι).NeBot := by
  constructor
  intro he
  have hh : (∅ : Set ι) ∈ countableClosure ι := he ▸ mem_bot
  exact not_countable_univ (α := ι) (by simpa using mem_cocountable.mp (cocountable_le hh))

/-- Singletons are small in a T₁ alphabet. -/
theorem omits [T1Space ι] : OmitsPoints (countableClosure ι) := by
  intro a
  change (closure ({a}ᶜ : Set ι)ᶜ).Countable
  rw [compl_compl,isClosed_singleton.closure_eq]
  exact countable_singleton _

/-- Positive label sets have uncountable closure. -/
theorem positive_iff {D : Set ι} :
    (∃ᶠ a in countableClosure ι, a ∈ D) ↔ ¬ (closure D).Countable := by
  change (¬ (closure Dᶜᶜ).Countable) ↔ _
  rw [compl_compl]

/-- Any countable dense set of the alphabet supplies a local π-base. -/
theorem pi_character [Uncountable ι] [SeparableSpace ι] :
    CountablePiCharacter (Tree (countableClosure ι)) := by
  obtain ⟨D,hc,hd⟩ := exists_countable_dense ι
  exact countable_pi_character hc (positive_iff.mpr (by
    rw [hd.closure_eq]; exact not_countable_univ))

/-- The range of a convergent subsequence has countable closure.
Its complement contradicts convergence to the filter. -/
theorem no_limit [T2Space ι] [SeqCompactSpace ι] : NoLimit (countableClosure ι) := by
  intro f hf
  obtain ⟨x,φ,hφ,hx⟩ := SeqCompactSpace.tendsto_subseq f
  have hs : (closure (range (f ∘ φ))).Countable :=
    ((countable_range _).insert x).mono
      (closure_minimal (subset_insert _ _) hx.isCompact_insert_range.isClosed)
  have hp : ∃ᶠ a in countableClosure ι, a ∈ range (f ∘ φ) :=
    fun hn ↦ ((hf.comp hφ.tendsto_atTop).eventually hn).exists.elim
      fun n hh ↦ hh (mem_range_self n)
  exact positive_iff.mp hp hs

end CountableClosure

end TopologyByExample.FilterTree
