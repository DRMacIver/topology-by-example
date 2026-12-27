/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Data.Set.Card

/-!
# Small open covers of order at most two

For compact metric spaces it suffices to construct arbitrarily fine
open covers with no triple intersections. The auxiliary indices may
form an infinite family, such as the vertices of a lattice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Arbitrarily fine open covers with no three distinct members
meeting give covering dimension at most one. -/
theorem dimAtMostOneSpace_of_small_covers {ι : Type*}
    (h : ∀ ε : ℝ, 0 < ε → ∃ B : ι → Set X, (∀ i, IsOpen (B i)) ∧
      (∀ x : X, ∃ i, x ∈ B i) ∧ (∀ i, ∀ x ∈ B i, ∀ y ∈ B i, dist y x < ε) ∧
      ∀ x : X, ∀ i j k, x ∈ B i → x ∈ B j → x ∈ B k → i = j ∨ i = k ∨ j = k) :
    DimAtMostOneSpace X := by
  constructor
  intro m U ho hu
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho hu.ge
  obtain ⟨B, hop, hcover, hsmall, htwo⟩ := h δ hδ
  cases isEmpty_or_nonempty X with
  | inl e => exact ⟨U, ho, fun _ ↦ Subset.rfl, hu, fun x ↦ isEmptyElim x⟩
  | inr e =>
    have hs (a : ι) : ∃ i, B a ⊆ U i := by
      rcases (B a).eq_empty_or_nonempty with hem | ⟨x, hx⟩
      · obtain ⟨x⟩ := e
        obtain ⟨i, -⟩ := hball x trivial
        exact ⟨i, hem ▸ empty_subset _⟩
      obtain ⟨i, hi⟩ := hball x trivial
      exact ⟨i, fun y hy ↦ hi (mem_ball.mpr (hsmall _ _ hx _ hy))⟩
    choose f hf using hs
    let V (i : Fin m) := ⋃ a : {a // f a = i}, B a.val
    refine ⟨V, fun _ ↦ isOpen_iUnion fun _ ↦ hop _, fun i ↦ iUnion_subset fun a ↦
      (hf a).trans (congrArg U a.property).le, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
    · obtain ⟨a, ha⟩ := hcover x
      exact mem_iUnion.mpr ⟨f a, mem_iUnion.mpr ⟨⟨a, rfl⟩, ha⟩⟩
    · by_contra! h
      obtain ⟨i, j, k, hi, hj, hk, hij, hik, hjk⟩ := (two_lt_ncard_iff (toFinite _)).mp h
      obtain ⟨⟨a, rfl⟩, ha⟩ := mem_iUnion.mp (show x ∈ V i from hi)
      obtain ⟨⟨b, rfl⟩, hb⟩ := mem_iUnion.mp (show x ∈ V j from hj)
      obtain ⟨⟨c, rfl⟩, hc⟩ := mem_iUnion.mp (show x ∈ V k from hk)
      rcases htwo x a b c ha hb hc with h | h | h
      · exact hij (congrArg f h)
      · exact hik (congrArg f h)
      · exact hjk (congrArg f h)

end TopologyByExample
