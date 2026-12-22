/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.SparseTwin081
import Mathlib.Tactic.TypeStar

/-!
# Countable targets and discrete subspaces

An open cover game with a Markov strategy reduces to a countable family of
point targets. Their neighbourhood kernels can be joined in a sum and
multiplied in a product. Discrete subspaces of a sum can instead be tested
one summand at a time, as can those of a space with a countable remainder.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CoverGames

/-- A Markov strategy for the Rothberger game is equivalent to a countable
coinitial subset of the specialisation preorder. This includes the empty space. -/
theorem markov_iff_countable_targets :
    Wins .point .one .current X ↔ ∃ s : Set X, s.Countable ∧ ∀ x, ∃ a ∈ s, x ⤳ a := by
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨fun _ ↦ ⟨∅, countable_empty, isEmptyElim⟩, fun _ ↦ markov_of_countable⟩
  | inr he =>
    constructor
    · intro h
      obtain ⟨a, ha⟩ := pointTargets h
      refine ⟨range a, countable_range a, fun x ↦ ?_⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp (ha.symm ▸ mem_univ x)
      exact ⟨a n, mem_range_self n, mem_nhdsKer_singleton.mp hn⟩
    · rintro ⟨s, hs, hc⟩
      obtain ⟨a, ha⟩ := countable_iff_exists_subset_range.mp hs
      apply markov_of_sequence a
      intro x
      obtain ⟨y, hy, hxy⟩ := hc x
      obtain ⟨n, rfl⟩ := ha hy
      exact ⟨n, specializes_iff_forall_open.mp hxy⟩

/-- Closed subspaces inherit the point-target strategy. -/
theorem markov_of_closedEmbedding {f : X → Y} (hf : IsClosedEmbedding f)
    (h : Wins .point .one .current Y) : Wins .point .one .current X := by
  obtain ⟨s, hs, hc⟩ := markov_iff_countable_targets.mp h
  refine markov_iff_countable_targets.mpr ⟨f ⁻¹' s, hs.preimage hf.injective, fun x ↦ ?_⟩
  obtain ⟨a, ha, hxa⟩ := hc (f x)
  obtain ⟨b, rfl⟩ := specializes_iff_forall_closed.mp hxa _ hf.isClosed_range (mem_range_self x)
  exact ⟨b, ha, hf.isInducing.specializes_iff.mp hxa⟩

/-- A sum is Markov Rothberger precisely when each summand is. -/
theorem markov_rothberger_sum_iff :
    Wins .point .one .current (X ⊕ Y) ↔
      Wins .point .one .current X ∧ Wins .point .one .current Y := by
  constructor
  · exact fun h ↦ ⟨markov_of_closedEmbedding .inl h, markov_of_closedEmbedding .inr h⟩
  rintro ⟨hx, hy⟩
  obtain ⟨s, hs, cs⟩ := markov_iff_countable_targets.mp hx
  obtain ⟨t, ht, ct⟩ := markov_iff_countable_targets.mp hy
  refine markov_iff_countable_targets.mpr
    ⟨Sum.inl '' s ∪ Sum.inr '' t, (hs.image _).union (ht.image _), ?_⟩
  rintro (x | y)
  · obtain ⟨a, ha, hxa⟩ := cs x
    exact ⟨Sum.inl a, Or.inl ⟨a, ha, rfl⟩, hxa.map continuous_inl⟩
  · obtain ⟨b, hb, hyb⟩ := ct y
    exact ⟨Sum.inr b, Or.inr ⟨b, hb, rfl⟩, hyb.map continuous_inr⟩

/-- The point-target test is multiplicative on nonempty spaces. -/
theorem markov_rothberger_prod_iff [Nonempty X] [Nonempty Y] :
    Wins .point .one .current (X × Y) ↔
      Wins .point .one .current X ∧ Wins .point .one .current Y := by
  simp only [markov_iff_countable_targets]
  constructor
  · rintro ⟨s, hs, hc⟩
    refine ⟨⟨Prod.fst '' s, hs.image _, fun x ↦ ?_⟩, ⟨Prod.snd '' s, hs.image _, fun y ↦ ?_⟩⟩
    · obtain ⟨a, ha, hxa⟩ := hc (x, Classical.arbitrary Y)
      exact ⟨a.1, ⟨a, ha, rfl⟩, hxa.fst⟩
    · obtain ⟨a, ha, hya⟩ := hc (Classical.arbitrary X, y)
      exact ⟨a.2, ⟨a, ha, rfl⟩, hya.snd⟩
  · rintro ⟨⟨s, hs, cs⟩, ⟨t, ht, ct⟩⟩
    refine ⟨s ×ˢ t, hs.prod ht, fun p ↦ ?_⟩
    obtain ⟨a, ha, hxa⟩ := cs p.1
    obtain ⟨b, hb, hyb⟩ := ct p.2
    exact ⟨(a, b), ⟨ha, hb⟩, hxa.prod hyb⟩

/-- Lindelöf C-spaces have countably many point targets. -/
theorem markov_of_cSpace_lindelof [CSpace X] [LindelofSpace X] :
    Wins .point .one .current X := by
  have hcover : (univ : Set X) ⊆ ⋃ y : X, interior (saturation {y}) := by
    intro x hx
    obtain ⟨y, _, hy⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x hx
    exact mem_iUnion.mpr ⟨y, hy⟩
  obtain ⟨s, hs, hc⟩ := isLindelof_univ.elim_countable_subcover
    (fun y : X ↦ interior (saturation {y})) (fun _ ↦ isOpen_interior) hcover
  refine markov_iff_countable_targets.mpr ⟨s, hs, fun x ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hc (mem_univ x))
  have hm : x ∈ saturation {y} := interior_subset hxy
  rw [saturation_singleton_eq] at hm
  exact ⟨y, hy, specLE_iff_specializes.mp hm⟩

end CoverGames

namespace CountableSpread

/-- Taking traces of discrete sets along continuous injections preserves discreteness. -/
theorem countable_trace [CountableSpread X] {f : X → Y} (hf : Continuous f)
    (hi : Function.Injective f) {s : Set Y} (hs : IsDiscrete s) :
    (f '' (f ⁻¹' s)).Countable :=
  (CountableSpread.out _ (hs.preimage hf.continuousOn hi)).image _

/-- Countable spread is componentwise for sums. -/
theorem sum_iff : CountableSpread (X ⊕ Y) ↔ CountableSpread X ∧ CountableSpread Y := by
  constructor
  · intro h
    exact ⟨countableSpread_of_embedding (Y := X ⊕ Y) .inl,
      countableSpread_of_embedding (Y := X ⊕ Y) .inr⟩
  rintro ⟨hx, hy⟩
  refine ⟨fun s hs ↦ ?_⟩
  refine ((countable_trace continuous_inl Sum.inl_injective hs).union
    (countable_trace continuous_inr Sum.inr_injective hs)).mono ?_
  rintro (x | y) h
  · exact Or.inl ⟨x, h, rfl⟩
  · exact Or.inr ⟨y, h, rfl⟩

/-- An embedded subspace with countable remainder detects countable spread. -/
theorem iff_of_countable_remainder {f : X → Y} (hf : IsEmbedding f)
    (hc : (range f)ᶜ.Countable) : CountableSpread Y ↔ CountableSpread X := by
  refine ⟨fun _ ↦ countableSpread_of_embedding hf, fun _ ↦ ⟨fun s hs ↦ ?_⟩⟩
  refine ((countable_trace hf.continuous hf.injective hs).union hc).mono ?_
  intro y hy
  by_cases h : y ∈ range f
  · obtain ⟨x, rfl⟩ := h
    exact Or.inl ⟨x, hy, rfl⟩
  · exact Or.inr h

/-- The open extension has a singleton remainder. -/
theorem openExtension_iff : CountableSpread (OpenExtension X) ↔ CountableSpread X :=
  iff_of_countable_remainder OpenExtension.isEmbedding_some
    (by rw [OpenExtension.range_some, compl_compl]; exact countable_singleton _)

/-- The closed extension has a singleton remainder. -/
theorem closedExtension_iff : CountableSpread (ClosedExtension X) ↔ CountableSpread X :=
  iff_of_countable_remainder ClosedExtension.isEmbedding_some
    (by rw [ClosedExtension.range_some, compl_compl]; exact countable_singleton _)

end CountableSpread

end TopologyByExample
