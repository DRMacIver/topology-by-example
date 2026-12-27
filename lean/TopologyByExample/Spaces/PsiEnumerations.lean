/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiPartitions

/-!
# Testing partitioners on enumerated traces

For injectively enumerated families, a subset of the naturals is a partitioner
exactly when its characteristic function has the prescribed eventual values
along the enumerations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function

namespace TopologyByExample.PsiPartitions.Data

variable {I : Type} (A : Data I)

/-- Eventual membership along each trace implies the partitioner condition. -/
theorem partitions_of_eventually {S : Set I} {Z : Set ℕ} {u : I → ℕ → ℕ}
    (hu : ∀ i, range (u i) = A.trace i)
    (h : ∀ i, ∀ᶠ n in atTop, u i n ∈ Z ↔ i ∈ S) : A.Partitions S Z := by
  constructor
  · intro i hi
    obtain ⟨k, hk⟩ := eventually_atTop.1 (h i)
    rw [← hu]
    apply ((finite_Iio k).image (u i)).subset
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, lt_of_not_ge (fun e ↦ hn ((hk n e).mpr hi)), rfl⟩
  intro i hi
  obtain ⟨k, hk⟩ := eventually_atTop.1 (h i)
  rw [← hu]
  apply ((finite_Iio k).image (u i)).subset
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, lt_of_not_ge (fun e ↦ hi ((hk n e).mp hn)), rfl⟩

/-- Any partitioner has the prescribed eventual values along injective enumerations. -/
theorem eventually_of_partitions {S : Set I} {Z : Set ℕ} {u : I → ℕ → ℕ}
    (hu : ∀ i, range (u i) = A.trace i) (hi : ∀ i, Injective (u i))
    (h : A.Partitions S Z) (i : I) : ∀ᶠ n in atTop, u i n ∈ Z ↔ i ∈ S := by
  have hm (n : ℕ) : u i n ∈ A.trace i := hu i ▸ mem_range_self n
  by_cases hs : i ∈ S
  · obtain ⟨k, hk⟩ := ((h.1 i hs).preimage (hi i).injOn).bddAbove
    exact (eventually_gt_atTop k).mono fun n hn ↦ iff_of_true
      (by_contra fun hf ↦ hn.not_ge (hk (show n ∈ u i ⁻¹' (A.trace i \ Z) from ⟨hm n, hf⟩))) hs
  obtain ⟨k, hk⟩ := ((h.2 i hs).preimage (hi i).injOn).bddAbove
  exact (eventually_gt_atTop k).mono fun n hn ↦ iff_of_false
    (fun hf ↦ hn.not_ge (hk (show n ∈ u i ⁻¹' (A.trace i ∩ Z) from ⟨hm n, hf⟩))) hs

end TopologyByExample.PsiPartitions.Data
