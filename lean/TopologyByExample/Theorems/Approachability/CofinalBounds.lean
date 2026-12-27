/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Descent
public import TopologyByExample.Theorems.CantorColouring.Approach

/-!
# Cofinal subsets with bounded countable parts

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr CantorColouring Cardinal Order

variable {T L : Type} [LinearOrder T] [LinearOrder L] {R : Ground T}
    {s : Scale T L} {M : Frame T} {D : ℕ → Query} {a : L}
    {p : List T} {r : Reading T L} {e : Sketch}

theorem cofinal_component {I : Type} [Countable I] (h : ℵ₀ < cof (Iio a))
    (f : I → Set L) (hf : ∀ i, f i ⊆ Iio a)
    (he : ∀ y < a, ∃ i, ∃ z ∈ f i, y ≤ z) : ∃ i, Ladder a (f i) := by
  by_contra hn
  have hg (i : I) : ∃ y : Iio a, ∀ z ∈ f i, z < y.val := by
    have hi : ¬∀ y < a, ∃ z ∈ f i, y ≤ z := fun e ↦ hn ⟨i, hf i, e⟩
    push Not at hi
    obtain ⟨y, hy, he⟩ := hi
    exact ⟨⟨y, hy⟩, he⟩
  choose g hg using hg
  obtain ⟨y, hy⟩ := above ((mk_le_aleph0 (α := I)).trans_lt h) g
  obtain ⟨i, z, hz, hl⟩ := he _ y.property
  exact (show (g i).val < y.val from hy i).not_ge (hl.trans (hg i z hz).le)

/-- If the index set has countable cofinality, one bounded piece is
cofinal. Otherwise every countable selection already lies in a bounded
piece. -/
theorem cofinal_parts {I : Type} [LinearOrder I] (h : ℵ₀ < cof (Iio a))
    (f : I → Set L) (hf : ∀ i, f i ⊆ Iio a) (hm : Monotone f)
    (he : ∀ y < a, ∃ i, ∃ z ∈ f i, y ≤ z) :
    ∃ S, Ladder a S ∧ ∀ W ⊆ S, W.Countable → ∃ i, W ⊆ f i := by
  rcases le_or_gt (cof I) ℵ₀ with hl | hl
  · obtain ⟨s, hs, hg⟩ := exists_cof_eq I
    have : Countable s := mk_le_aleph0_iff.mp (hg.le.trans hl)
    have hh (y) (hy : y < a) : ∃ i : s, ∃ z ∈ f i.val, y ≤ z := by
      obtain ⟨i, z, hz, hz'⟩ := he y hy
      obtain ⟨j, hj, hi⟩ := hs i
      exact ⟨⟨j, hj⟩, z, hm hi hz, hz'⟩
    obtain ⟨i, hi⟩ := cofinal_component h (fun i : s ↦ f i.val) (fun _ ↦ hf _) hh
    exact ⟨_, hi, fun _ ht _ ↦ ⟨_, ht⟩⟩
  · refine ⟨⋃ i, f i, ⟨iUnion_subset hf, fun y hy ↦ ?_⟩, ?_⟩
    · obtain ⟨i, z, hz, ht⟩ := he y hy
      exact ⟨z, mem_iUnion.mpr ⟨i, hz⟩, ht⟩
    intro W hw hc
    have hi (w : W) : ∃ i, w.val ∈ f i := mem_iUnion.mp (hw w.property)
    choose g hg using hi
    obtain ⟨i, hi⟩ := above ((le_aleph0_iff_set_countable.mpr hc).trans_lt hl) g
    exact ⟨i, fun w h ↦ hm (hi ⟨w, h⟩).le (hg ⟨w, h⟩)⟩

end TopologyByExample.Approachability
