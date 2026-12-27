/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin009

/-!
# Thinning countably many sets for fewer than the bounding number of tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter

namespace TopologyByExample.WideDiscrete

open Cardinal CardinalCharacteristics

/-- If every row is almost contained in every test set, a single
amalgamation can retain almost all of each row and still pass every test. -/
theorem thin {X : Type*} {K : Type} {s : ℕ → Set X} (hc : ∀ n, (s n).Countable)
    (B : K → Set X) (hb : ∀ k n, (s n \ B k).Finite) (hk : #K < boundingNumber) :
    ∃ A ⊆ ⋃ n, s n, (∀ n, (s n \ A).Finite) ∧ ∀ k, (A \ B k).Finite := by
  classical
  obtain ⟨code, hi⟩ := countable_iff_exists_injOn.mp (countable_iUnion hc)
  choose b h using fun k n ↦ ((hb k n).image code).bddAbove
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt ((mk_range_le (f := b)).trans_lt hk)
  let A := ⋃ n, {x ∈ s n | g n < code x}
  refine ⟨A, iUnion_mono fun n ↦ sep_subset _ _, fun n ↦ ?_, fun k ↦ ?_⟩
  · apply Set.Finite.of_finite_image (f := code) _
      (hi.mono (sdiff_subset.trans (subset_iUnion s n)))
    refine (finite_Iic (g n)).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    exact le_of_not_gt fun ht ↦ hx.2 (mem_iUnion.mpr ⟨n, hx.1, ht⟩)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg (b k) (mem_range_self k))
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ B k) (fun n _ ↦ hb k n)).subset ?_
  intro x hx
  obtain ⟨n, hn, hg'⟩ := mem_iUnion.mp hx.1
  have he : x ∈ s n \ B k := ⟨hn, hx.2⟩
  refine mem_iUnion₂.mpr ⟨n, show n < N from lt_of_not_ge fun hl ↦ ?_, he⟩
  exact hg'.not_ge ((h k n (mem_image_of_mem _ he)).trans (hN n hl))

end TopologyByExample.WideDiscrete
