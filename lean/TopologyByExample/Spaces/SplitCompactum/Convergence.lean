/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitCompactum.Traces
public import TopologyByExample.Spaces.SplitCompactum.Sequence
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.SmallPropertySets

/-!
# Convergent sequences in the splitting compactum

The sequence of isolated points of the splitting compactum has no convergent subsequence, so the
space is neither sequentially compact nor scattered. The remainder is infinite, and countable
subsets of it have second countable closures, so it contains nontrivial convergent sequences.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SplitCompactum

/-- The splitting compactum is not sequentially compact. -/
theorem not_seqCompactSpace : ¬ SeqCompactSpace Point := fun _ ↦ by
  obtain ⟨x, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq principal
  have hs : Alpha.Converges x (range (principal ∘ φ)) := by
    intro U hU
    have hf : ((principal ∘ φ) ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact ht hU)
    exact (hf.image (principal ∘ φ)).subset
      (by rintro _ ⟨⟨k, rfl⟩, hk⟩; exact ⟨k, hk, rfl⟩)
  have hf := finite_principal hs
  rw [inter_eq_self_of_subset_left (range_comp_subset_range φ principal)] at hf
  exact infinite_range_of_injective (principal_injective.comp hφ.injective) hf

/-- The splitting compactum is not scattered. -/
theorem not_scatteredSpace : ¬ ScatteredSpace Point := fun _ ↦
  not_seqCompactSpace OpenProblemTheorems.seqCompactSpace_of_compact_scattered

/-- The splitting compactum has at least continuum many points. -/
theorem not_mk_lt_continuum : ¬ Cardinal.mk Point < Cardinal.continuum :=
  SmallPropertySets.not_card_lt_continuum_of_compact_t2_not_scattered not_scatteredSpace

/-- The splitting compactum contains a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace : ¬ SequentiallyDiscreteSpace Point := fun h ↦ by
  have hi : (range principal)ᶜ.Infinite := fun hf ↦ by
    have : Countable Point := countable_univ_iff.1
      (union_compl_self (range principal) ▸ (countable_range principal).union hf.countable)
    exact not_seqCompactSpace seqCompactSpace_of_compactSpace_of_countable
  let u := hi.natEmbedding
  let v (n : ℕ) : Point := (u n).val
  have hv : Function.Injective v := Subtype.val_injective.comp u.injective
  have h2 : SecondCountableTopology (closure (range v)) := by
    refine secondCountable _ (countable_range v) ?_
    rintro _ ⟨n, rfl⟩
    exact (u n).property
  have : CompactSpace (closure (range v)) :=
    isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  obtain ⟨x, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq
    fun n ↦ (⟨v n, subset_closure (mem_range_self n)⟩ : closure (range v))
  have h3 := h.eventually_eq_of_tendsto (fun n ↦ v (φ n)) x.val
    ((continuous_subtypeVal.tendsto x).comp ht)
  obtain ⟨N, hN⟩ := eventually_atTop.1 h3
  exact hφ.injective.ne (Nat.succ_ne_self N) (hv ((hN _ (Nat.le_succ N)).trans (hN N le_rfl).symm))

end TopologyByExample.SplitCompactum
