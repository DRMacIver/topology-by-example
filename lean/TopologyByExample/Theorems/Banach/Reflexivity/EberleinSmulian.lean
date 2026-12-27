/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.WeakCluster
public import TopologyByExample.Theorems.Banach.Reflexivity.WeakMetrizable
import TopologyByExample.Theorems.Banach.Reflexivity.Dentability

/-!
# The Eberlein–Šmulian theorem

In the weak topology of any real normed space, relative compactness is
equivalent to the existence of weakly convergent subsequences, and
compactness is equivalent to sequential compactness. Relatively weakly
compact sets are Fréchet–Urysohn. Weakly compact sets are metrizable
exactly when they are separable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {s : Set (WeakSpace ℝ E)}

/-- **Eberlein–Šmulian theorem**, relative version. -/
theorem isCompact_weak_closure_iff_tendsto_subseq :
    IsCompact (closure s) ↔ ∀ u : ℕ → WeakSpace ℝ E, (∀ n, u n ∈ s) →
      ∃ x : WeakSpace ℝ E, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  constructor
  · intro hc u hu
    obtain ⟨x, _, ht⟩ := tendsto_subseq_of_isCompact_weak_closure
      (hc.of_isClosed_subset isClosed_closure (closure_mono (range_subset_iff.mpr hu)))
    exact ⟨x, ht⟩
  · intro h
    refine isCompact_weak_closure_iff_forall_cluster.mpr fun u hu ↦ ?_
    obtain ⟨x, φ, hφ, ht⟩ := h u hu
    exact ⟨x, MapClusterPt.of_comp hφ.tendsto_atTop ht.mapClusterPt⟩

/-- **Eberlein–Šmulian theorem**. Compactness and sequential compactness agree
in the weak topology of a real normed space. -/
theorem isCompact_weak_iff_isSeqCompact : IsCompact s ↔ IsSeqCompact s := by
  refine ⟨fun hc u hu ↦ ?_, fun h ↦
    isCompact_weak_iff_isCountablyCompact.mpr h.isCountablyCompact⟩
  have ht : IsCompact (closure s) := hc.isClosed.closure_eq.symm ▸ hc
  obtain ⟨x, φ, hφ, hx⟩ := isCompact_weak_closure_iff_tendsto_subseq.mp ht u hu
  exact ⟨x, hc.isClosed.mem_of_tendsto hx (Eventually.of_forall fun n ↦ hu (φ n)), φ, hφ, hx⟩

/-- Any relatively weakly compact subset is Fréchet–Urysohn in the weak topology. -/
theorem frechetUrysohnSpace_of_isCompact_weak_closure (hc : IsCompact (closure s)) :
    FrechetUrysohnSpace s := by
  constructor
  intro t x hx
  have hsub : Subtype.val '' t ⊆ s := image_subset_iff.mpr fun z _ ↦ z.property
  have ht := hc.of_isClosed_subset isClosed_closure (closure_mono hsub)
  obtain ⟨u, hu, hu'⟩ := (mem_weak_closure_iff_seq_limit ht).mp (closure_subtype.mp hx)
  choose v hv he using hu
  exact ⟨v, hv, tendsto_subtype_rng.mpr ((funext he).symm ▸ hu')⟩

/-- On a weakly compact subset, weak separability and metrizability coincide. -/
theorem metrizableSpace_iff_separableSpace_of_isCompact_weak (hc : IsCompact s) :
    MetrizableSpace s ↔ SeparableSpace s := by
  have := isCompact_iff_compactSpace.mp hc
  constructor
  · intro _
    infer_instance
  · intro _
    obtain ⟨t, htc, _, ht⟩ := exists_countable_dense_subset s
    have hs := isSeparable_weak_closure
      ((htc.preimage (toWeakSpace ℝ E).injective).isSeparable)
    rw [image_preimage_eq _ (toWeakSpace ℝ E).surjective] at hs
    exact metrizableSpace_of_isCompact_weak_of_isSeparable hc (hs.mono (preimage_mono ht))

/-- Bounded sequences in reflexive spaces admit weakly convergent subsequences. -/
theorem IsReflexive.tendsto_subseq (h : IsReflexive E) {u : ℕ → E}
    (hu : Bornology.IsBounded (range u)) :
    ∃ x : E, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      Tendsto (toWeakSpace ℝ E ∘ u ∘ φ) atTop (𝓝 (toWeakSpace ℝ E x)) := by
  obtain ⟨y, φ, hφ, hy⟩ := isCompact_weak_closure_iff_tendsto_subseq.mp
    (h.isCompact_weak_closure hu) (toWeakSpace ℝ E ∘ u)
    (fun n ↦ mem_image_of_mem _ (mem_range_self n))
  obtain ⟨x, rfl⟩ := (toWeakSpace ℝ E).surjective y
  exact ⟨x, φ, hφ, hy⟩

end TopologyByExample.Banach
