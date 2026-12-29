/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread.Support
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace
import TopologyByExample.Theorems.Separation

/-!
# Perfectly normal images of closed subspaces

In a compact Hausdorff space of countable spread and countable tightness,
failure of hereditary separability gives a nonseparable perfectly normal
compactum. Take a left-separated sequence of length ω₁ and use continuous
functions separating each term from the closure of its predecessors.
Countable tightness bounds the supports on the closure of the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CountableSpread

open Set TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

/-- Failure of hereditary separability gives a left-separated sequence in the
ambient space. -/
private theorem left_separated (h : ¬ HereditarilySeparableSpace X) :
    ∃ x : OmegaOne → X, ∀ a, x a ∉ closure (x '' Iio a) := by
  obtain ⟨S, hs⟩ : ∃ S : Set X, ¬ SeparableSpace S := by
    by_contra! hall
    exact h ⟨hall⟩
  obtain ⟨x, hx⟩ := Szentmiklossy.exists_leftSeparated hs
  refine ⟨Subtype.val ∘ x, fun a ha ↦ hx a ?_⟩
  rw [closure_subtype, image_image]
  exact ha

/-- Each point of the closure belongs to the closure of some initial segment. -/
private theorem initial_closure [CountablyTightSpace X] {x : OmegaOne → X}
    {z : X} (hz : z ∈ closure (range x)) : ∃ a, z ∈ closure (x '' Iic a) := by
  obtain ⟨D, hd, hc, hz'⟩ := CountablyTightSpace.out _ _ hz
  choose! i hi using fun y (hy : y ∈ D) ↦ mem_range.mp (hd hy)
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hc.image i)
  have hsub : D ⊆ x '' Iic a := fun y hy ↦ ⟨i y, ha (mem_image_of_mem i hy), hi y hy⟩
  exact ⟨a, closure_mono hsub hz'⟩

variable [CompactSpace X] [T2Space X] [CountablyTightSpace X] [CountableSpread X]

/-- A compact Hausdorff space of countable spread and countable tightness which
is not hereditarily separable has a closed subspace with a nonseparable,
perfectly normal compact image in the product of ω₁ real lines. -/
theorem exists_perfectlyNormal_image (h : ¬ HereditarilySeparableSpace X) :
    ∃ (C : Set X) (_ : IsClosed C) (f : C → OmegaOne → ℝ), Continuous f ∧
      PerfectlyNormalSpace (range f) ∧ ¬ SeparableSpace (range f) := by
  obtain ⟨x, hx⟩ := left_separated h
  have sep (a) : ∃ u : X → ℝ, Continuous u ∧ u (x a) = 1 ∧
      ∀ z ∈ closure (x '' Iio a), u z = 0 := by
    obtain ⟨u, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
      isClosed_closure (isClosed_singleton (x := x a)) (disjoint_singleton_right.mpr (hx a))
    exact ⟨u, u.continuous, h1 rfl, fun _ hz ↦ h0 hz⟩
  choose u hu h1 h0 using sep
  let C := closure (range x)
  have : CompactSpace C := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : CountableSpread C := countableSpread_of_embedding Topology.IsEmbedding.subtypeVal
  let f : C → OmegaOne → ℝ := fun z a ↦ u a z
  have hf : Continuous f := continuous_pi fun a ↦ (hu a).comp continuous_subtypeVal
  have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range hf)
  have hb (y : range f) : ∃ a, ∀ i, a < i → y.val i = 0 := by
    obtain ⟨_, z, rfl⟩ := y
    obtain ⟨a, ha⟩ := initial_closure z.property
    exact ⟨a, fun i hi ↦ h0 i _ (closure_mono
      (image_mono (fun _ hj ↦ lt_of_le_of_lt hj hi)) ha)⟩
  refine ⟨C, isClosed_closure, f, hf, perfectlyNormal_of_bounded_support
    hf.rangeFactorization rangeFactorization_surjective hb,
    not_separable_of_bounded_support hb fun i ↦ ?_⟩
  exact ⟨rangeFactorization f ⟨x i, subset_closure (mem_range_self i)⟩,
    (h1 i).trans_ne one_ne_zero⟩

end TopologyByExample.CountableSpread
