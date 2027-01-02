/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Tests
public import TopologyByExample.Theorems.Transversal.Embedding
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Full selection on submatrices and tests in subspaces

Selection from all rows of every thinning is inherited by an arbitrary
sequence of distinct rows. A dichotomy checked inside a subspace applies
to any matrix there, since any transversal in the ambient space can be
taken inside the matrix.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

open Transversal

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}

/-- Full selection persists on subfamilies of rows, after arbitrary
thinning in the retained rows. -/
theorem Transversal.HasFull.reindex (h : HasFull x s) (hs : Rows x s)
    {e : ℕ → ℕ} (he : Injective e) {r : ℕ → Set X} (hr : ∀ i, r i ⊆ s (e i)) :
    HasFull x r := by
  classical
  intro t ht hi
  let u := extend e t s
  have hu (i) : u i ⊆ s i ∧ (u i).Infinite := by
    by_cases hn : i ∈ range e
    · obtain ⟨j, rfl⟩ := hn
      rw [show u (e j) = t j from he.extend_apply _ _ j]
      exact ⟨(ht j).trans (hr j), hi j⟩
    rw [show u i = s i from extend_apply' _ _ i hn]
    exact ⟨Subset.rfl, (hs i).2.1⟩
  obtain ⟨A, ha, hm⟩ := h u (fun i ↦ (hu i).1) (fun i ↦ (hu i).2)
  refine ⟨A, ha, fun i _ ↦ ?_⟩
  rw [← show u (e i) = t i from he.extend_apply _ _ i]
  exact hm (e i) (mem_univ _)

variable {Y : Type*} [TopologicalSpace Y] {y : Y} {f : Y → X}

private theorem lift_rows (hs : Rows x s) (hd : Pairwise (Disjoint on s))
    (hf : IsEmbedding f) (he : f y = x) (hD : ∀ i, s i ⊆ range f) :
    ∃ t, Rows y t ∧ Pairwise (Disjoint on t) ∧ (fun i ↦ f '' t i) = s := by
  let t i := f ⁻¹' s i
  have eq (i) : f '' t i = s i := image_preimage_eq_of_subset (hD i)
  exact ⟨t, fun i ↦ ⟨(hs i).1.preimage hf.injective,
    .of_image f (by rw [eq]; exact (hs i).2.1),
    (converges_image_iff hf he _).mp (by rw [eq]; exact (hs i).2.2)⟩,
    fun i j hij ↦ disjoint_left.mpr fun _ hz hw ↦ disjoint_left.mp (hd hij) hz hw,
    funext eq⟩

/-- Use the full dichotomy in a subspace containing the matrix. -/
theorem FullAt.on_matrix (h : FullAt y) (hs : Rows x s) (hd : Pairwise (Disjoint on s))
    (hf : IsEmbedding f) (he : f y = x) (hD : ∀ i, s i ⊆ range f) (ht : HasFull x s) :
    ∃ A, Converges x A ∧ Captures s A .half := by
  obtain ⟨t, hr, hdis, eq⟩ := lift_rows hs hd hf he hD
  rw [← eq] at ht ⊢
  suffices ∃ A, Converges y A ∧ Captures t A .half by
    obtain ⟨A, ha, hc⟩ := this
    refine ⟨_, (converges_image_iff hf he _).mpr ha, ?_⟩
    simpa only [Captures, ← image_sdiff hf.injective,
      finite_image_iff hf.injective.injOn] using hc
  apply h t hr hdis
  intro u hu hi
  obtain ⟨A, ha, hm⟩ := ht (fun i ↦ f '' u i) (fun i ↦ image_mono (hu i))
    (fun i ↦ (hi i).image hf.injective.injOn)
  refine ⟨_, (converges_image_iff hf he _).mp
    (ha.subset (image_preimage_subset f A)), fun i him ↦ ?_⟩
  obtain ⟨_, ⟨z, hz, rfl⟩, ha⟩ := hm i him
  exact ⟨z, hz, ha⟩

/-- Use the partial dichotomy in a subspace containing the matrix. -/
theorem PartialAt.on_matrix (h : PartialAt y) (hs : Rows x s) (hd : Pairwise (Disjoint on s))
    (hf : IsEmbedding f) (he : f y = x) (hD : ∀ i, s i ⊆ range f)
    (ht : ∀ u : ℕ → Set X, (∀ i, u i ⊆ s i) → (∀ i, (u i).Infinite) →
      ∃ A, Converges x A ∧ Captures u A .four) :
    ∃ A, Converges x A ∧ Captures s A .three := by
  obtain ⟨t, hr, hdis, eq⟩ := lift_rows hs hd hf he hD
  rw [← eq] at ht ⊢
  suffices ∃ A, Converges y A ∧ Captures t A .three by
    obtain ⟨A, ha, hc⟩ := this
    refine ⟨_, (converges_image_iff hf he _).mpr ha, ?_⟩
    simpa only [Captures, ← image_inter hf.injective,
      infinite_image_iff hf.injective.injOn] using hc
  apply h t hr hdis
  intro u hu hi
  obtain ⟨A, ha, hm⟩ := ht (fun i ↦ f '' u i) (fun i ↦ image_mono (hu i))
    (fun i ↦ (hi i).image hf.injective.injOn)
  refine ⟨_, (converges_image_iff hf he _).mp
    (ha.subset (image_preimage_subset f A)), ?_⟩
  simpa only [Captures, ← image_inter_preimage, image_nonempty] using hm

end TopologyByExample.Alpha
