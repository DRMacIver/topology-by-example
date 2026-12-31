/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentSubsequences
public import TopologyByExample.Theorems.RothbergerSelections
public import TopologyByExample.Theorems.CompactTests

/-!
# Subsequence selection on compact Hausdorff subspaces

Rothberger selection and pseudoradiality can give a limit outside a
given compact subspace. Coherence or the coincidence test for compact
Hausdorff domains lets us choose one back in the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactSequence

open CoverGames CompactTests
open scoped _root_.OnePoint

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every sequence in a compact set has a subsequence converging in
the ambient space. -/
@[expose] def Select (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∀ K : Set Y, IsCompact K → ∀ u : ℕ → Y, (∀ n, u n ∈ K) →
    ∃ x : Y, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x)

/-- Closedness after pulling back a compact Hausdorff subspace along
a compact Hausdorff test map. -/
theorem closed_preimage [KTwoHausdorff X] {K : Set X} (hk : IsCompact K) [T2Space K]
    {L : Type u} [TopologicalSpace L] [CompactSpace L] [T2Space L]
    {f : L → X} (hf : Continuous f) : IsClosed (f ⁻¹' K) := by
  have := isCompact_iff_compactSpace.mp hk
  have hc := KTwoHausdorff.out (L × K) _ _ (hf.comp continuous_fst)
    (continuous_subtypeVal.comp continuous_snd)
  have he : f ⁻¹' K = Prod.fst '' {z : L × K | f z.1 = z.2.val} := by
    ext x
    constructor
    · exact fun h ↦ ⟨(x, ⟨f x, h⟩), rfl, rfl⟩
    rintro ⟨⟨x, y⟩, he, rfl⟩
    exact show f x ∈ K from (show f x = y.val from he).symm ▸ y.property
  rw [he]
  exact isClosedMap_fst_of_compactSpace _ hc

/-- Test on the compact convergent sequence. -/
theorem seqClosed [KTwoHausdorff X] {K : Set X} (hk : IsCompact K) [T2Space K] :
    IsSeqClosed K := by
  intro f x hf hx
  let g (z : OnePoint ℕ) := OnePoint.elim z x f
  have hg : Continuous g := (OnePoint.continuous_iff_from_nat _).mpr hx
  let e : ULift.{u} (OnePoint ℕ) ≃ₜ OnePoint ℕ := Homeomorph.ulift
  have hc : IsClosed (g ⁻¹' K) := e.isClosed_preimage.mp (closed_preimage hk
    (hg.comp e.continuous))
  exact hc.closure_subset_iff.mpr (show range ((↑) : ℕ → OnePoint ℕ) ⊆ _ from by
    rintro _ ⟨n, rfl⟩; exact hf n) (OnePoint.denseRange_coe ∞)

/-- Rothberger selection gives a limit because every subsequence clusters. -/
theorem Select.rothberger (h : Wins .point .one .sequence X) : Select X := by
  intro K hk u hu
  apply rothberger_subsequence h
  intro φ _
  obtain ⟨x, -, hx⟩ := hk.isCountablyCompact.seq_clusterPt (u ∘ φ)
    (Eventually.of_forall fun n ↦ hu (φ n))
  exact ⟨x, hx⟩

/-- A cluster point suffices for pseudoradial spaces. -/
theorem Select.pseudo [RadialMore.Pseudo X] : Select X := by
  intro K hk u hu
  obtain ⟨p, -, hp⟩ := hk.isCountablyCompact.seq_clusterPt u (Eventually.of_forall hu)
  obtain ⟨x, -, φ, hφ, hx⟩ := RadialMore.Pseudo.subsequence_in_open isOpen_univ (mem_univ p) hp
  exact ⟨x, φ, hφ, hx⟩

/-- Sequential compactness suffices for the ambient selection. -/
theorem Select.seqCompact [SeqCompactSpace X] : Select X :=
  fun _ _ u _ ↦ SeqCompactSpace.tendsto_subseq u

/-- Coherence gives the conclusion on all compact sets. -/
theorem Select.coherent [CoherentSpace X] [R0Space X] (h : Select X)
    {K : Set X} (hk : IsCompact K) : IsSeqCompact K := by
  intro u hu
  obtain ⟨x, φ, hp, hx⟩ := h K hk u hu
  exact CoherentSpace.subsequence_in_compact hk hu hp hx

/-- The coincidence test gives it on compact Hausdorff subspaces. -/
theorem Select.two [KTwoHausdorff X] (h : Select X) {K : Set X}
    (hk : IsCompact K) [T2Space K] : IsSeqCompact K := by
  intro u hu
  obtain ⟨x, φ, hp, hx⟩ := h K hk u hu
  exact ⟨x, seqClosed hk (fun n ↦ hu (φ n)) hx, φ, hp, hx⟩

end TopologyByExample.CompactSequence
