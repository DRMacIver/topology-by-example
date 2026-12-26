/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionImages
public import TopologyByExample.Theorems.RothbergerGamma
public import TopologyByExample.Operators.SparseTwin001

/-!
# Selection principles under standard constructions

Countably many images handle products by countable spaces and the addition of
countably many points. The reverse implications follow from projections or
closed inclusions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable spaces have the γ property. -/
theorem OmegaGamma.of_countable [Countable X] : OmegaGamma X :=
  of_strategic CoverGames.markov_of_countable.strategic

/-- The Hurewicz property of finite powers pulls back along inducing maps with closed range. -/
theorem OmegaHurewicz.of_isInducing (h : OmegaHurewicz Y) {f : X → Y}
    (hf : IsInducing f) (hr : IsClosed (range f)) : OmegaHurewicz X := by
  intro n
  refine (h n).of_isInducing (IsInducing.piMap (f := fun _ ↦ f) fun _ ↦ hf) ?_
  rw [range_piMap]
  exact isClosed_set_pi fun _ _ ↦ hr

/-- Every finite power of a σ-compact space is Hurewicz. -/
theorem OmegaHurewicz.of_sigmaCompact [SigmaCompactSpace X] : OmegaHurewicz X :=
  fun _ ↦ hurewicz_of_sigmaCompact

/-- A product with a countable space preserves the γ property. -/
theorem OmegaGamma.prod_countable (h : OmegaGamma X) [Countable Y] : OmegaGamma (X × Y) :=
  h.of_countable_images (fun y x ↦ (x, y)) (fun _ ↦ continuous_id.prodMk continuous_const)
    fun p ↦ ⟨p.2, p.1, rfl⟩

/-- A product with a countable space preserves the δ property. -/
theorem GerlitsNagyDelta.prod_countable (h : GerlitsNagyDelta X) [Countable Y] :
    GerlitsNagyDelta (X × Y) :=
  h.of_countable_images (fun y x ↦ (x, y)) (fun _ ↦ continuous_id.prodMk continuous_const)
    fun p ↦ ⟨p.2, p.1, rfl⟩

private theorem countable_remainder [Nonempty X] {f : X → Y} (hf : Continuous f)
    (hc : (range f)ᶜ.Countable) :
    ∃ g : ℕ → X → Y, (∀ n, Continuous (g n)) ∧ ∀ y, ∃ n x, g n x = y := by
  classical
  let R := (range f)ᶜ
  have : Countable R := hc.to_subtype
  obtain ⟨a, ha⟩ := exists_surjective_nat (Option R)
  let p : Option R → X → Y := fun r ↦ r.elim f (fun y _ ↦ y.val)
  refine ⟨fun n ↦ p (a n), fun n ↦ ?_, fun y ↦ ?_⟩
  · change Continuous (p (a n))
    cases a n with
    | none => exact hf
    | some y => exact continuous_const
  by_cases h : y ∈ range f
  · obtain ⟨x, rfl⟩ := h
    obtain ⟨n, hn⟩ := ha none
    exact ⟨n, x, congrArg (fun r ↦ p r x) hn⟩
  obtain ⟨n, hn⟩ := ha (some ⟨y, h⟩)
  exact ⟨n, Classical.arbitrary X, congrArg (fun r ↦ p r (Classical.arbitrary X)) hn⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem countable_of_empty_image [IsEmpty X] {f : X → Y} (hc : (range f)ᶜ.Countable) :
    Countable Y := by
  rw [range_eq_empty, compl_empty, countable_univ_iff] at hc
  exact hc

/-- Adding countably many points to a γ-subspace preserves the γ property. -/
theorem OmegaGamma.of_countable_remainder (h : OmegaGamma X) {f : X → Y} (hf : Continuous f)
    (hc : (range f)ᶜ.Countable) : OmegaGamma Y := by
  rcases isEmpty_or_nonempty X with he | he
  · have := countable_of_empty_image hc
    exact of_countable
  obtain ⟨g, hg, hs⟩ := countable_remainder hf hc
  exact h.of_countable_images g hg hs

/-- Adding countably many points to a δ-subspace preserves the δ property. -/
theorem GerlitsNagyDelta.of_countable_remainder (h : GerlitsNagyDelta X)
    {f : X → Y} (hf : Continuous f) (hc : (range f)ᶜ.Countable) : GerlitsNagyDelta Y := by
  rcases isEmpty_or_nonempty X with he | he
  · have := countable_of_empty_image hc
    exact OmegaGamma.of_countable.delta
  obtain ⟨g, hg, hs⟩ := countable_remainder hf hc
  exact h.of_countable_images g hg hs

/-- Adding countably many points preserves Hurewicz selection in all finite powers. -/
theorem OmegaHurewicz.of_countable_remainder (h : OmegaHurewicz X)
    {f : X → Y} (hf : Continuous f) (hc : (range f)ᶜ.Countable) : OmegaHurewicz Y := by
  rcases isEmpty_or_nonempty X with he | he
  · have := countable_of_empty_image hc
    exact OmegaGamma.of_countable.omegaHurewicz
  obtain ⟨g, hg, hs⟩ := countable_remainder hf hc
  exact h.of_countable_images g hg hs

/-- Adding countably many points preserves Hurewicz selection. -/
theorem Hurewicz.of_countable_remainder (h : Hurewicz X) {f : X → Y} (hf : Continuous f)
    (hc : (range f)ᶜ.Countable) : Hurewicz Y := by
  rcases isEmpty_or_nonempty X with he | he
  · have := countable_of_empty_image hc
    exact OmegaGamma.of_countable.omegaHurewicz.hurewicz
  obtain ⟨g, hg, hs⟩ := countable_remainder hf hc
  exact h.of_countable_images g hg hs

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem countable_right [Countable Y] :
    (range (Sum.inl : X → X ⊕ Y))ᶜ.Countable := by
  refine (countable_range (Sum.inr : Y → X ⊕ Y)).mono ?_
  rintro (x | y) h
  · exact (h (mem_range_self x)).elim
  exact mem_range_self y

/-- A sum with a countable space preserves Hurewicz selection in all finite powers. -/
theorem OmegaHurewicz.sum_countable (h : OmegaHurewicz X) [Countable Y] :
    OmegaHurewicz (X ⊕ Y) :=
  h.of_countable_remainder continuous_inl countable_right

/-- A sum with a countable space preserves the γ property. -/
theorem OmegaGamma.sum_countable (h : OmegaGamma X) [Countable Y] : OmegaGamma (X ⊕ Y) :=
  h.of_countable_remainder continuous_inl countable_right

/-- A sum with a countable space preserves the δ property. -/
theorem GerlitsNagyDelta.sum_countable (h : GerlitsNagyDelta X) [Countable Y] :
    GerlitsNagyDelta (X ⊕ Y) :=
  h.of_countable_remainder continuous_inl countable_right

/-- Each summand has Hurewicz finite powers if the sum does. -/
theorem OmegaHurewicz.left_of_sum (h : OmegaHurewicz (X ⊕ Y)) : OmegaHurewicz X :=
  h.of_closedEmbedding IsClosedEmbedding.inl

/-- The γ property of the sum implies that of either summand. -/
theorem OmegaGamma.left_of_sum (h : OmegaGamma (X ⊕ Y)) : OmegaGamma X :=
  h.of_isInducing IsClosedEmbedding.inl.isEmbedding.isInducing
    IsClosedEmbedding.inl.isClosed_range

/-- The δ property of the sum implies that of either summand. -/
theorem GerlitsNagyDelta.left_of_sum (h : GerlitsNagyDelta (X ⊕ Y)) : GerlitsNagyDelta X :=
  h.of_isInducing IsClosedEmbedding.inl.isEmbedding.isInducing
    IsClosedEmbedding.inl.isClosed_range

open ClosedExtension

omit [TopologicalSpace X] in
private theorem countable_extra :
    (range (ClosedExtension.some : X → ClosedExtension X))ᶜ.Countable := by
  rw [range_some, compl_compl]
  exact countable_singleton _

/-- Adjoining a point to all nonempty open sets preserves and reflects Hurewicz selection. -/
theorem Hurewicz.closedExtension_iff : Hurewicz (ClosedExtension X) ↔ Hurewicz X :=
  ⟨fun h ↦ h.of_closedEmbedding isClosedEmbedding_some,
    fun h ↦ h.of_countable_remainder continuous_some countable_extra⟩

/-- Adjoining a point to all nonempty open sets preserves and reflects Hurewicz finite powers. -/
theorem OmegaHurewicz.closedExtension_iff :
    OmegaHurewicz (ClosedExtension X) ↔ OmegaHurewicz X :=
  ⟨fun h ↦ h.of_closedEmbedding isClosedEmbedding_some,
    fun h ↦ h.of_countable_remainder continuous_some countable_extra⟩

/-- Adjoining a point to all nonempty open sets preserves and reflects the γ property. -/
theorem OmegaGamma.closedExtension_iff : OmegaGamma (ClosedExtension X) ↔ OmegaGamma X :=
  ⟨fun h ↦ h.of_isInducing isEmbedding_some.isInducing isClosed_range_some,
    fun h ↦ h.of_countable_remainder continuous_some countable_extra⟩

/-- Adjoining a point to all nonempty open sets preserves and reflects the δ property. -/
theorem GerlitsNagyDelta.closedExtension_iff :
    GerlitsNagyDelta (ClosedExtension X) ↔ GerlitsNagyDelta X :=
  ⟨fun h ↦ h.of_isInducing isEmbedding_some.isInducing isClosed_range_some,
    fun h ↦ h.of_countable_remainder continuous_some countable_extra⟩

end TopologyByExample.SelectionPrinciples
