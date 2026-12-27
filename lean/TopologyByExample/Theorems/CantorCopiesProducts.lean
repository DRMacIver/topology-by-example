/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.TinyBundle020
import Mathlib.Topology.MetricSpace.Perfect

/-!
# Cantor copies in sums and products

An uncountable compact second-countable Hausdorff image
contains a Cantor set. This controls paths and projections
of Cantor copies. A sum can be treated without separation
by using a closed trace instead.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ContainsCantorSet

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An uncountable closed trace on a Cantor copy contains a Cantor copy. -/
theorem of_closed_trace {f : X → Y} (hf : IsEmbedding f) {g : (ℕ → Bool) → Y}
    (hg : IsEmbedding g) (hc : IsClosed (g ⁻¹' range f)) (hu : ¬(g ⁻¹' range f).Countable) :
    ContainsCantorSet X := by
  let := metrizableSpaceMetric (ℕ → Bool)
  obtain ⟨a, ha, hc, hi⟩ := hc.exists_nat_bool_injection_of_not_countable hu
  choose b hb using fun p ↦ show g (a p) ∈ range f from ha (mem_range_self p)
  refine ⟨b, hf.of_comp_iff.mp ?_⟩
  rw [show f ∘ b = g ∘ a from funext hb]
  exact hg.comp (hc.isClosedEmbedding hi).isEmbedding

/-- A disjoint sum contains the Cantor set exactly when some summand does. -/
theorem sum_iff : ContainsCantorSet (X ⊕ Y) ↔ ContainsCantorSet X ∨ ContainsCantorSet Y := by
  refine ⟨?_, fun h ↦ h.elim (fun x ↦ x.embedding IsEmbedding.inl)
    (fun y ↦ y.embedding IsEmbedding.inr)⟩
  rintro ⟨g, hg⟩
  by_cases h : (g ⁻¹' range Sum.inl).Countable
  · refine .inr (of_closed_trace IsEmbedding.inr hg
      (isClosed_range_inr.preimage hg.continuous) ?_)
    intro k
    have : Countable (ℕ → Bool) := countable_univ_iff.mp ((h.union k).mono fun p _ ↦ by
      change g p ∈ range Sum.inl ∨ g p ∈ range Sum.inr
      cases g p with
      | inl x => exact .inl (mem_range_self x)
      | inr y => exact .inr (mem_range_self y))
    exact not_compactSetsCountable (X := ℕ → Bool)
      ⟨id, IsEmbedding.id⟩ CompactSetsCountable.of_countable
  exact .inl (of_closed_trace IsEmbedding.inl hg
    (isClosed_range_inl.preimage hg.continuous) h)

/-- Each continuous image of a compact second-countable space in a
Hausdorff space with no Cantor copy is countable. -/
theorem countable_range [T2Space X] [CompactSpace Y] [SecondCountableTopology Y]
    (hn : ¬ ContainsCantorSet X) {f : Y → X} (hf : Continuous f) : (range f).Countable := by
  have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range hf)
  have : SecondCountableTopology (range f) :=
    secondCountable_of_compact_surjection hf.rangeFactorization rangeFactorization_surjective
  have := metrizableSpace_of_t3_secondCountable (range f)
  by_contra hu
  exact hn ((of_compact_metrizable (X := range f) (fun h ↦ hu h.to_set)).embedding
    IsEmbedding.subtypeVal)

/-- A Hausdorff space with no Cantor copy has only constant paths. -/
theorem totallyPathDisconnected [T2Space X] (hn : ¬ ContainsCantorSet X) :
    TotallyPathDisconnectedSpace X where
  eq_of_joined x y := by
    rintro ⟨p⟩
    have : Countable (range p) := (countable_range hn p.continuous).to_subtype
    have := Path.compactSpace_range p
    have : PreconnectedSpace (range p) :=
      isPreconnected_iff_preconnectedSpace.mp (isPreconnected_range p.continuous)
    have ht : (univ : Set (range p)).Subsingleton :=
      (to_countable (univ : Set (range p))).isTotallyDisconnected _ Subset.rfl isPreconnected_univ
    exact congrArg Subtype.val (ht
      (mem_univ (⟨x, 0, p.source⟩ : range p)) (mem_univ (⟨y, 1, p.target⟩ : range p)))

/-- A nonempty partner preserves any Cantor copy in the first factor. -/
theorem prod [Nonempty Y] (h : ContainsCantorSet X) : ContainsCantorSet (X × Y) :=
  h.embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y))

/-- Some projection of a Cantor copy in a product of Hausdorff spaces
has an uncountable compact metrizable image. -/
theorem of_prod [T2Space X] [T2Space Y] (h : ContainsCantorSet (X × Y)) :
    ContainsCantorSet X ∨ ContainsCantorSet Y := by
  obtain ⟨g, hg⟩ := h
  by_contra! hn
  have hx := countable_range hn.1 (continuous_fst.comp hg.continuous)
  have hy := countable_range hn.2 (continuous_snd.comp hg.continuous)
  have hc : (range g).Countable := (hx.prod hy).mono (by
    rintro _ ⟨p, rfl⟩
    exact ⟨mem_range_self p, mem_range_self p⟩)
  have : Countable (ℕ → Bool) := countable_univ_iff.mp (by simpa using hc.preimage hg.injective)
  exact not_compactSetsCountable (X := ℕ → Bool)
    ⟨id, IsEmbedding.id⟩ CompactSetsCountable.of_countable

end TopologyByExample.ContainsCantorSet
