/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Bounded
public import TopologyByExample.Theorems.PfaCompactness.CClosed

/-!
# Countably compact hereditarily normal Hausdorff spaces under PFA

Nyikos, Soukup and Veličković's conclusion on countable closures follows by combining
compactness and countable tightness with C-closedness and diagonal selection.
Every sequence therefore lies in a compact Fréchet–Urysohn subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompletelyNormalSpace X]
    [CountablyCompactSpace X]

/-- Under PFA every separable countably compact completely normal Hausdorff space is
compact and Fréchet–Urysohn. -/
theorem compact_frechet_of_pfa_separable_t5 [SeparableSpace X] (hp : SetTheory.PFA) :
    CompactSpace X ∧ FrechetUrysohnSpace X := by
  obtain ⟨hc, ht⟩ := compact_tight_of_pfa_separable_t5 (X := X) hp
  have : StronglyKCSpace X := ⟨isCClosed_of_pfa hp⟩
  exact ⟨hc, frechetUrysohn_of_countablyCompact_t5_stronglyKC⟩

/-- Nyikos–Soukup–Veličković, Corollary 1.4. Under PFA each countable subset of a
countably compact completely normal Hausdorff space has compact Fréchet–Urysohn
closure. -/
theorem closure_compact_frechet_of_pfa_t5 (hp : SetTheory.PFA) {s : Set X} (hs : s.Countable) :
    IsCompact (closure s) ∧ FrechetUrysohnSpace (closure s) := by
  obtain ⟨hc, ht⟩ := closure_compact_tight_of_pfa_t5 hp hs
  have : CompactSpace (closure s) := isCompact_iff_compactSpace.mp hc
  have : CompletelyNormalSpace (closure s) := IsInducing.subtypeVal.completelyNormalSpace
  have : StronglyKCSpace (closure s) := ⟨isCClosed_of_pfa hp⟩
  exact ⟨hc, frechetUrysohn_of_countablyCompact_t5_stronglyKC⟩

/-- Nyikos–Soukup–Veličković, Theorem 0.1. Under PFA every countably compact
completely normal Hausdorff space is sequentially compact. -/
theorem seqCompact_of_pfa_countablyCompact_t5 (hp : SetTheory.PFA) :
    SeqCompactSpace X := by
  rw [seqCompactSpace_iff]
  intro s _
  obtain ⟨hc, hf⟩ := closure_compact_frechet_of_pfa_t5 hp (countable_range s)
  let K := closure (range s)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have : SeqCompactSpace K := seqCompactSpace_of_compactSpace_t2_sequentialSpace
  let t : ℕ → K := fun n ↦ ⟨s n, subset_closure (mem_range_self n)⟩
  obtain ⟨y, -, φ, hφ, hy⟩ := isSeqCompact_univ (x := t) (fun _ ↦ mem_univ _)
  exact ⟨y.val, mem_univ _, φ, hφ, continuous_subtypeVal.continuousAt.tendsto.comp hy⟩

/-- Under PFA a countably compact completely normal Hausdorff space of countable
tightness is Fréchet–Urysohn. -/
theorem frechet_of_pfa_countablyCompact_t5 [CountablyTightSpace X] (hp : SetTheory.PFA) :
    FrechetUrysohnSpace X := by
  constructor
  intro A x hx
  obtain ⟨D, hD, hc, hxD⟩ := CountablyTightSpace.out A x hx
  have := (closure_compact_frechet_of_pfa_t5 hp hc).2
  let E := ((↑) : closure D → X) ⁻¹' D
  have hxE : (⟨x, hxD⟩ : closure D) ∈ closure E := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    have h : Subtype.val '' E = D := by
      rw [image_preimage_eq_iff, Subtype.range_val]
      exact subset_closure
    rw [h]
    exact hxD
  obtain ⟨u, hu, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure E hxE
  exact ⟨Subtype.val ∘ u, fun n ↦ hD (hu n), continuous_subtypeVal.continuousAt.tendsto.comp ht⟩

end TopologyByExample.CompactHausdorff
