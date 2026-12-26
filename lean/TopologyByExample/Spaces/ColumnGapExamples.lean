/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnGapConstruction
public import TopologyByExample.Spaces.ColumnGapCoverage
public import TopologyByExample.Spaces.ColumnGapSeparation
import TopologyByExample.Theorems.SparseTwin044

/-!
# Column limits and the bounding number

A common eventual bound for all layer heights gives pseudonormality and
precludes pseudocompactness. If the bounding number equals ℵ₁ the partition
of the scale regions with empty initial layers reverses both conclusions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.ColumnGap

open CardinalCharacteristics

namespace Data

variable (C : Data)

/-- Each pair of layers has a pointwise bound on both of its sections. -/
theorem exists_bound (a : OmegaOne) :
    ∃ f : ℕ → ℕ, ∀ s n m, Nat.pair n m ∈ C.gap.layer s a → m ≤ f n := by
  choose f hf using fun n ↦ ((C.finite false a n).union (C.finite true a n)).bddAbove
  refine ⟨f, ?_⟩
  intro s n m h
  apply hf n
  cases s
  · exact .inl h
  exact .inr h

/-- If the bounding number exceeds ℵ₁ the heights of all layers have a
common eventual bound. -/
theorem bounded_of_boundingNumber_ne (h : boundingNumber ≠ ℵ₁) : C.Bounded := by
  choose f hf using C.exists_bound
  have he : IsEventuallyBounded (range f) := by
    by_contra he
    exact h (boundingNumber_eq_aleph_one_iff.mpr ⟨f, he⟩)
  obtain ⟨g, hg⟩ := isEventuallyBounded_iff_eventuallyLT.mp he
  refine ⟨g, fun s a ↦ finite_of_sections
    (fun n ↦ (C.finite s a n).subset fun _ h ↦ h.1.1) ?_⟩
  exact (hg _ (mem_range_self a)).mono fun n hn m hm ↦
    hn.not_ge ((pair_mem_upper.mp hm.2).trans (hf a s n m hm.1.1))

/-- Coverage forces the bounding number to be ℵ₁. -/
theorem boundingNumber_of_covers (h : C.Covers) : boundingNumber = ℵ₁ :=
  by_contra fun hb ↦ C.not_covers_of_bounded (C.bounded_of_boundingNumber_ne hb) h

/-- The finite bottom sections can be absorbed into the cutoff. -/
theorem cleared_bounded (h : C.Bounded) : C.cleared.Bounded := by
  obtain ⟨g, hg⟩ := h
  obtain ⟨f, hf⟩ := C.exists_bound ⊥
  refine ⟨fun n ↦ max (g n) (f n + 1), fun s a ↦ ?_⟩
  rw [C.cleared_bottom, sdiff_empty]
  change ((if a = ⊥ then ∅ else C.gap.layer s a) ∩ _).Finite
  by_cases ha : a = ⊥
  · rw [ite_eq_left ha, empty_inter]
    exact finite_empty
  rw [ite_eq_right ha]
  apply (hg s a).subset
  rintro k ⟨hk, hkg⟩
  change max (g (Nat.unpair k).1) (f (Nat.unpair k).1 + 1) ≤ (Nat.unpair k).2 at hkg
  obtain ⟨hg', hf'⟩ := max_le_iff.mp hkg
  refine ⟨⟨hk, fun h0 ↦ ?_⟩, hg'⟩
  have he := hf s (Nat.unpair k).1 (Nat.unpair k).2 (by rwa [Nat.pair_unpair])
  exact (Nat.lt_succ_self _).not_ge (hf'.trans he)

/-- Any partition of the positive scale regions has a common cutoff exactly
when the bounding number is larger than ℵ₁. -/
theorem bounded_iff_boundingNumber_ne (hp : C.Partitions) :
    C.Bounded ↔ boundingNumber ≠ ℵ₁ := by
  refine ⟨fun h hb ↦ ?_, C.bounded_of_boundingNumber_ne⟩
  exact C.cleared.not_covers_of_bounded (C.cleared_bounded h)
    (C.cleared.covers_of_partitions (C.cleared_partitions hp) C.cleared_bottom hb)

/-- The countable paracompactness test for a partition of the scale regions. -/
theorem countablyParacompactSpace_iff_boundingNumber_ne (hp : C.Partitions) :
    CountablyParacompactSpace C.Space ↔ boundingNumber ≠ ℵ₁ :=
  C.countablyParacompactSpace_iff.trans (C.bounded_iff_boundingNumber_ne hp)

/-- The pseudonormality test for a partition of the scale regions. -/
theorem pseudonormalSpace_iff_boundingNumber_ne (hp : C.Partitions) :
    PseudonormalSpace C.Space ↔ boundingNumber ≠ ℵ₁ :=
  C.pseudonormalSpace_iff.trans (C.bounded_iff_boundingNumber_ne hp)

/-- The complementary pseudocompactness test when the initial layers are empty. -/
theorem pseudocompactSpace_iff_boundingNumber_eq (hp : C.Partitions)
    (he : ∀ s, C.gap.layer s ⊥ = ∅) :
    PseudocompactSpace C.Space ↔ boundingNumber = ℵ₁ :=
  C.pseudocompactSpace_iff.trans ⟨C.boundingNumber_of_covers, C.covers_of_partitions hp he⟩

/-- Coverage prevents pseudonormality. -/
theorem not_pseudonormalSpace_of_covers (h : C.Covers) : ¬ PseudonormalSpace C.Space :=
  fun hp ↦ C.not_covers_of_bounded (C.pseudonormalSpace_iff.mp hp) h

/-- Coverage prevents countable paracompactness. -/
theorem not_countablyParacompactSpace_of_covers (h : C.Covers) :
    ¬ CountablyParacompactSpace C.Space :=
  fun hp ↦ C.not_covers_of_bounded (C.countablyParacompactSpace_iff.mp hp) h

end Data

/-- Existence of a covering array is equivalent to the bounding number being ℵ₁. -/
theorem exists_covers_iff : (∃ C : Data, C.Covers) ↔ boundingNumber = ℵ₁ := by
  constructor
  · rintro ⟨C, h⟩
    exact C.boundingNumber_of_covers h
  intro hb
  exact ⟨_, scalePartition.cleared.covers_of_partitions
    (scalePartition.cleared_partitions partitions_scale) scalePartition.cleared_bottom hb⟩

/-- The existence test for a pseudocompact space obtained by adjoining column limits. -/
theorem exists_pseudocompactSpace_iff :
    (∃ C : Data, PseudocompactSpace C.Space) ↔ boundingNumber = ℵ₁ := by
  simp only [Data.pseudocompactSpace_iff, exists_covers_iff]

/-- Place an arbitrary two-sided gap entirely in the row of height zero. -/
def groundRow (G : TwoSidedGap.Data) : Data := by
  let q (n : ℕ) := Nat.pair n 0
  have hq : Function.Injective q := fun _ _ e ↦ (Nat.pair_eq_pair.mp e).1
  refine ⟨⟨fun s i ↦ q '' G.layer s i, ?_, ?_, fun i ↦
    disjoint_image_of_injective hq (G.disjoint i), ?_⟩, ?_⟩
  · intro s i j h
    rw [← image_sdiff hq]
    exact (G.mono s h).image q
  · intro s i j h
    rw [← image_sdiff hq]
    exact (G.strict s h).image hq.injOn
  · intro S h
    apply G.gap (q ⁻¹' S)
    intro i
    obtain ⟨hl, hr⟩ := h i
    constructor
    · simpa only [preimage_sdiff, preimage_image_eq _ hq] using hl.preimage hq.injOn
    simpa only [preimage_inter, preimage_image_eq _ hq] using hr.preimage hq.injOn
  · intro s a n
    apply (finite_singleton 0).subset
    rintro m ⟨k, _, e⟩
    exact (Nat.pair_eq_pair.mp e).2.symm

/-- The constant cutoff one works above a gap in the row of height zero. -/
theorem bounded_groundRow (G : TwoSidedGap.Data) : (groundRow G).Bounded := by
  refine ⟨fun _ ↦ 1, fun s a ↦ finite_empty.subset ?_⟩
  rintro k ⟨⟨⟨n, _, rfl⟩, _⟩, hk⟩
  exact (Nat.not_succ_le_zero 0 ((pair_mem_upper (g := fun _ ↦ 1) (n := n)).mp hk)).elim

/-- A common cutoff precludes pseudocompactness. -/
theorem Data.not_pseudocompactSpace_of_bounded (C : Data) (h : C.Bounded) :
    ¬ PseudocompactSpace C.Space :=
  fun hp ↦ C.not_covers_of_bounded h (C.pseudocompactSpace_iff.mp hp)

/-- The two closed ordinal sides have an open countable complement. -/
theorem Data.countablyMetacompactSpace (C : Data) : CountablyMetacompactSpace C.Space := by
  let F := range (C.old ∘ C.gap.edge false) ∪ range (C.old ∘ C.gap.edge true)
  have hf : IsClosed F := (C.isClosedEmbedding_edge false).isClosed_range.union
    (C.isClosedEmbedding_edge true).isClosed_range
  have hc : Fᶜ.Countable := by
    apply ((countable_range (C.old ∘ C.gap.pt)).union (countable_range C.tip)).mono
    rintro (p | n) hx
    · cases p with
      | point n => exact .inl (mem_range_self n)
      | index s a =>
        cases s
        · exact (hx (.inl (mem_range_self a))).elim
        exact (hx (.inr (mem_range_self a))).elim
    exact .inr (mem_range_self n)
  have := hc.to_subtype
  apply countablyMetacompactSpace_of_open_of_countablyCompact_compl hf.isOpen_compl
  rw [compl_compl]
  simpa only [F, image_union, ← range_comp] using
    C.gap.isCountablyCompact_sides.image C.isOpenEmbedding_old.continuous

end TopologyByExample.ColumnGap
