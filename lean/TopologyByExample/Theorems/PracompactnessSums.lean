/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness
import Mathlib.Tactic.TypeStar

/-!
# Open selections in disjoint sums

Infinitely many of the given sets meet one summand. Choices made there
extend to the full sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem sum_subsequence {W : ℕ → Set (X ⊕ Y)} (hn : ∀ n, (W n).Nonempty) :
    (∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, (Sum.inl ⁻¹' W (φ n)).Nonempty) ∨
    (∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, (Sum.inr ⁻¹' W (φ n)).Nonempty) := by
  have hi : ∃ᶠ n in atTop, (Sum.inl ⁻¹' W n).Nonempty ∨ (Sum.inr ⁻¹' W n).Nonempty := by
    refine (Eventually.of_forall fun n ↦ ?_).frequently
    obtain ⟨x | y, h⟩ := hn n
    · exact .inl ⟨x, h⟩
    · exact .inr ⟨y, h⟩
  exact (frequently_or_distrib.mp hi).imp extraction_of_frequently_atTop
    extraction_of_frequently_atTop

private theorem cluster_of_subseq {D : Set X} {f : X → Y}
    (hd : ∀ u : ℕ → X, (∀ n, u n ∈ D) → ∃ x, MapClusterPt x atTop u) (hf : Continuous f)
    {u : ℕ → Y} (hu : ∃ᶠ n in atTop, u n ∈ f '' D) : ∃ y, MapClusterPt y atTop u := by
  obtain ⟨φ, hφ, hm⟩ := extraction_of_frequently_atTop hu
  choose v hv he using hm
  obtain ⟨x, hx⟩ := hd v hv
  refine ⟨f x, .of_comp hφ.tendsto_atTop ?_⟩
  rw [show u ∘ φ = f ∘ v from (funext he).symm]
  exact hx.continuousAt_comp hf.continuousAt

/-- Countable pracompactness of a disjoint sum. -/
theorem CountablyPracompactSpace.sum_iff : CountablyPracompactSpace (X ⊕ Y) ↔
    CountablyPracompactSpace X ∧ CountablyPracompactSpace Y := by
  constructor
  · intro h
    constructor
    · rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
      · exact of_countablyCompact
      exact h.dense_image (f := Sum.elim id (fun _ ↦ x)) (continuous_id.sumElim continuous_const)
        (Function.Surjective.denseRange fun z ↦ ⟨.inl z, rfl⟩)
    · rcases isEmpty_or_nonempty Y with he | ⟨⟨y⟩⟩
      · exact of_countablyCompact
      exact h.dense_image (f := Sum.elim (fun _ ↦ y) id) (continuous_const.sumElim continuous_id)
        (Function.Surjective.denseRange fun z ↦ ⟨.inr z, rfl⟩)
  rintro ⟨⟨D, hd, hc⟩, ⟨E, he, hl⟩⟩
  refine ⟨Sum.inl '' D ∪ Sum.inr '' E, dense_iff_inter_open.mpr ?_, fun u hu ↦ ?_⟩
  · rintro W ho ⟨x | y, hx⟩
    · obtain ⟨a, ha, hm⟩ := hd.inter_open_nonempty _ (ho.preimage continuous_inl) ⟨x, hx⟩
      exact ⟨.inl a, ha, .inl ⟨_, hm, rfl⟩⟩
    · obtain ⟨b, hb, hm⟩ := he.inter_open_nonempty _ (ho.preimage continuous_inr) ⟨y, hx⟩
      exact ⟨.inr b, hb, .inr ⟨_, hm, rfl⟩⟩
  have hi : ∃ᶠ n in atTop, u n ∈ Sum.inl '' D ∨ u n ∈ Sum.inr '' E :=
    (Eventually.of_forall hu).frequently
  exact (frequently_or_distrib.mp hi).elim (cluster_of_subseq hc continuous_inl)
    (cluster_of_subseq hl continuous_inr)

namespace SelectivelyPseudocompactSpace

private theorem along (h : SelectivelyPseudocompactSpace X)
    {W : ℕ → Set Y} (ho : ∀ n, IsOpen (W n)) (hn : ∀ n, (W n).Nonempty)
    {f : X → Y} (hf : Continuous f) (hi : ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ n, (f ⁻¹' W (φ n)).Nonempty) :
    ∃ u : ℕ → Y, (∀ n, u n ∈ W n) ∧ ∃ y, MapClusterPt y atTop u := by
  obtain ⟨φ, hφ, hm⟩ := hi
  obtain ⟨v, hv, x, hx⟩ := h _ (fun n ↦ (ho (φ n)).preimage hf) hm
  obtain ⟨u, hu, he⟩ := SelectivelySequentiallyPseudocompactSpace.extend_choice
    (v := f ∘ v) hn hφ hv
  refine ⟨u, hu, f x, .of_comp hφ.tendsto_atTop ?_⟩
  rw [he]
  exact hx.continuousAt_comp hf.continuousAt

/-- Selective pseudocompactness of a disjoint sum. -/
theorem sum_iff : SelectivelyPseudocompactSpace (X ⊕ Y) ↔
    SelectivelyPseudocompactSpace X ∧ SelectivelyPseudocompactSpace Y := by
  constructor
  · intro h
    constructor
    · rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
      · exact CountablyPracompactSpace.of_countablyCompact.selectivelyPseudocompact
      exact h.dense_image (f := Sum.elim id (fun _ ↦ x)) (continuous_id.sumElim continuous_const)
        (Function.Surjective.denseRange fun z ↦ ⟨.inl z, rfl⟩)
    · rcases isEmpty_or_nonempty Y with he | ⟨⟨y⟩⟩
      · exact CountablyPracompactSpace.of_countablyCompact.selectivelyPseudocompact
      exact h.dense_image (f := Sum.elim (fun _ ↦ y) id) (continuous_const.sumElim continuous_id)
        (Function.Surjective.denseRange fun z ↦ ⟨.inr z, rfl⟩)
  rintro ⟨hx, hy⟩ W ho hn
  exact (sum_subsequence hn).elim (hx.along ho hn continuous_inl) (hy.along ho hn continuous_inr)

end SelectivelyPseudocompactSpace

namespace SequentiallyPseudocompactSpace

private theorem along (h : SequentiallyPseudocompactSpace X)
    {W : ℕ → Set Y} (ho : ∀ n, IsOpen (W n))
    {f : X → Y} (hf : Continuous f) (hi : ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ n, (f ⁻¹' W (φ n)).Nonempty) :
    ∃ (y : Y) (ψ : ℕ → ℕ), StrictMono ψ ∧
      ∀ V ∈ 𝓝 y, ∀ᶠ n in atTop, (V ∩ W (ψ n)).Nonempty := by
  obtain ⟨φ, hφ, hm⟩ := hi
  obtain ⟨x, ψ, hψ, hx⟩ := h _ (fun n ↦ (ho (φ n)).preimage hf) hm
  refine ⟨f x, φ ∘ ψ, hφ.comp hψ, fun V hv ↦ ?_⟩
  exact (hx _ (hf.continuousAt.preimage_mem_nhds hv)).mono fun _ ⟨z, hz, hm⟩ ↦ ⟨f z, hz, hm⟩

/-- Sequential pseudocompactness of a disjoint sum. -/
theorem sum_iff : SequentiallyPseudocompactSpace (X ⊕ Y) ↔
    SequentiallyPseudocompactSpace X ∧ SequentiallyPseudocompactSpace Y := by
  constructor
  · intro h
    constructor
    · rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
      · exact fun _ _ hn ↦ isEmptyElim (hn 0).choose
      exact h.dense_image (f := Sum.elim id (fun _ ↦ x)) (continuous_id.sumElim continuous_const)
        (Function.Surjective.denseRange fun z ↦ ⟨.inl z, rfl⟩)
    · rcases isEmpty_or_nonempty Y with he | ⟨⟨y⟩⟩
      · exact fun _ _ hn ↦ isEmptyElim (hn 0).choose
      exact h.dense_image (f := Sum.elim (fun _ ↦ y) id) (continuous_const.sumElim continuous_id)
        (Function.Surjective.denseRange fun z ↦ ⟨.inr z, rfl⟩)
  rintro ⟨hx, hy⟩ W ho hn
  exact (sum_subsequence hn).elim (hx.along ho continuous_inl) (hy.along ho continuous_inr)

end SequentiallyPseudocompactSpace

namespace SelectivelySequentiallyPseudocompactSpace

private theorem along (h : SelectivelySequentiallyPseudocompactSpace X)
    {W : ℕ → Set Y} (ho : ∀ n, IsOpen (W n)) (hn : ∀ n, (W n).Nonempty)
    {f : X → Y} (hf : Continuous f) (hi : ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ n, (f ⁻¹' W (φ n)).Nonempty) :
    ∃ u : ℕ → Y, (∀ n, u n ∈ W n) ∧
      ∃ (y : Y) (ψ : ℕ → ℕ), StrictMono ψ ∧ Tendsto (u ∘ ψ) atTop (𝓝 y) := by
  obtain ⟨φ, hφ, hm⟩ := hi
  obtain ⟨v, hv, x, ψ, hψ, hx⟩ := h _ (fun n ↦ (ho (φ n)).preimage hf) hm
  obtain ⟨u, hu, he⟩ := extend_choice (v := f ∘ v) hn hφ hv
  refine ⟨u, hu, f x, φ ∘ ψ, hφ.comp hψ, ?_⟩
  rw [← Function.comp_assoc, he]
  exact hf.continuousAt.tendsto.comp hx

/-- Selective sequential pseudocompactness of a disjoint sum. -/
theorem sum_iff : SelectivelySequentiallyPseudocompactSpace (X ⊕ Y) ↔
    SelectivelySequentiallyPseudocompactSpace X ∧ SelectivelySequentiallyPseudocompactSpace Y := by
  constructor
  · intro h
    constructor
    · rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
      · exact fun _ _ hn ↦ isEmptyElim (hn 0).choose
      exact h.dense_image (f := Sum.elim id (fun _ ↦ x)) (continuous_id.sumElim continuous_const)
        (Function.Surjective.denseRange fun z ↦ ⟨.inl z, rfl⟩)
    · rcases isEmpty_or_nonempty Y with he | ⟨⟨y⟩⟩
      · exact fun _ _ hn ↦ isEmptyElim (hn 0).choose
      exact h.dense_image (f := Sum.elim (fun _ ↦ y) id) (continuous_const.sumElim continuous_id)
        (Function.Surjective.denseRange fun z ↦ ⟨.inr z, rfl⟩)
  rintro ⟨hx, hy⟩ W ho hn
  exact (sum_subsequence hn).elim (hx.along ho hn continuous_inl) (hy.along ho hn continuous_inr)

end SelectivelySequentiallyPseudocompactSpace

end TopologyByExample
