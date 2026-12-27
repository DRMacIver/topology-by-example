/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Maps.Proper.Basic
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Tactic.TypeStar

/-!
# Total countable compactness

Every sequence has a subsequence with range in a compact set. In a
compactly coherent space even a single cluster point suffices for this
conclusion. Saturating the compact test sets avoids any separation hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Some compact set catches infinitely many terms of each sequence. -/
def TotallyCountablyCompactSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ u : ℕ → X, ∃ K : Set X, IsCompact K ∧ ∃ᶠ n in atTop, u n ∈ K

namespace TotallyCountablyCompactSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The subsequence formulation of the compact containment condition. -/
theorem iff_subseq : TotallyCountablyCompactSpace X ↔
    ∀ u : ℕ → X, ∃ K : Set X, IsCompact K ∧
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, u (φ n) ∈ K := by
  refine ⟨fun h u ↦ ?_, fun h u ↦ ?_⟩
  · obtain ⟨K, hk, hi⟩ := h u
    exact ⟨K, hk, extraction_of_frequently_atTop hi⟩
  obtain ⟨K, hk, φ, hφ, hm⟩ := h u
  exact ⟨K, hk, hφ.tendsto_atTop.frequently (Eventually.of_forall hm).frequently⟩

/-- Compact containment gives compact closure when compact sets are closed. -/
theorem iff_compactClosure [KCSpace X] : TotallyCountablyCompactSpace X ↔
    ∀ u : ℕ → X, ∃ φ : ℕ → ℕ, StrictMono φ ∧ IsCompact (closure (range (u ∘ φ))) := by
  refine iff_subseq.trans ⟨fun h u ↦ ?_, fun h u ↦ ?_⟩
  · obtain ⟨K, hk, φ, hφ, hm⟩ := h u
    exact ⟨φ, hφ, hk.of_isClosed_subset isClosed_closure (closure_minimal
      (range_subset_iff.mpr hm) (KCSpace.isClosed_of_isCompact _ hk))⟩
  obtain ⟨φ, hφ, hc⟩ := h u
  exact ⟨_, hc, φ, hφ, fun n ↦ subset_closure (mem_range_self n)⟩

/-- A sequentially compact space is totally countably compact. -/
theorem of_seqCompact [SeqCompactSpace X] : TotallyCountablyCompactSpace X := by
  refine iff_subseq.mpr fun u ↦ ?_
  obtain ⟨x, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq u
  exact ⟨_, ht.isCompact_insert_range, φ, hφ, fun n ↦ .inr (mem_range_self n)⟩

/-- An ω-bounded space is totally countably compact. -/
theorem of_omegaBounded (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    TotallyCountablyCompactSpace X :=
  fun u ↦ ⟨_, h _ (countable_range u),
    (Eventually.of_forall fun n ↦ subset_closure (mem_range_self n)).frequently⟩

/-- Infinitely many visits to a compact set give a cluster point. -/
theorem countablyCompact (h : TotallyCountablyCompactSpace X) : CountablyCompactSpace X := by
  refine ⟨IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_⟩
  obtain ⟨K, hk, hi⟩ := h u
  obtain ⟨x, -, hx⟩ := hk.exists_mapClusterPt_of_frequently hi
  exact ⟨x, mem_univ _, hx⟩

/-- When all compact sets are finite, total countable compactness forces finiteness. -/
theorem finite [AnticompactSpace X] (h : TotallyCountablyCompactSpace X) : Finite X := by
  by_contra! hi
  let f := Infinite.natEmbedding X
  obtain ⟨K, hk, hf⟩ := h f
  exact (Nat.frequently_atTop_iff_infinite.mp hf)
    ((AnticompactSpace.finite_of_isCompact _ hk).preimage f.injective.injOn)

/-- A sequence with a cluster point cannot visit each compact subset of a compactly
coherent space only finitely often. -/
theorem frequently_compact [CompactlyCoherentSpace X] {u : ℕ → X} {x : X}
    (hx : MapClusterPt x atTop u) : ∃ K : Set X, IsCompact K ∧ ∃ᶠ n in atTop, u n ∈ K := by
  by_contra h
  have hf (K : Set X) (hk : IsCompact K) : {n | u n ∈ K}.Finite :=
    not_not.mp fun hi ↦ h ⟨K, hk, Nat.frequently_atTop_iff_infinite.mpr hi⟩
  let S := {n | x ∉ closure ({u n} : Set X)}
  let F := ⋃ n ∈ S, closure ({u n} : Set X)
  have hc : IsClosed F := by
    refine (CompactlyCoherentSpace.isClosed_iff F).mpr fun K hk ↦ ?_
    let T := {n | u n ∈ saturation K} ∩ S
    have ht : T.Finite := (hf _ (IsCompact.saturation hk)).subset inter_subset_left
    have he : Subtype.val ⁻¹' F = (Subtype.val : K → X) ⁻¹'
        (⋃ n ∈ T, closure ({u n} : Set X)) := by
      ext p
      simp only [mem_preimage, F, mem_iUnion, exists_prop]
      exact ⟨fun ⟨n, hn, hp⟩ ↦ ⟨n, ⟨mem_saturation_iff.mpr ⟨_, p.property, hp⟩, hn⟩, hp⟩,
        fun ⟨n, hn, hp⟩ ↦ ⟨n, hn.2, hp⟩⟩
    rw [he]
    exact (ht.isClosed_biUnion fun _ _ ↦ isClosed_closure).preimage continuous_subtypeVal
  have hm : ∀ᶠ n in atTop, u n ∈ F := by
    have ht : ¬ ∃ᶠ n in atTop, u n ∈ saturation ({x} : Set X) :=
      fun he ↦ h ⟨_, IsCompact.saturation isCompact_singleton, he⟩
    exact (not_frequently.mp ht).mono fun n hn ↦
      mem_iUnion₂.mpr ⟨n, fun hs ↦ hn (mem_saturation_iff.mpr ⟨x, rfl, hs⟩), subset_closure rfl⟩
  obtain ⟨n, hn, hm⟩ := mem_iUnion₂.mp (hc.mem_of_mapClusterPt hx hm)
  exact hn hm

/-- Countable compactness suffices for compactly coherent spaces. -/
theorem of_compactlyCoherent [CompactlyCoherentSpace X] [CountablyCompactSpace X] :
    TotallyCountablyCompactSpace X := by
  intro u
  have hc := isCountablyCompact_univ_iff.mpr (inferInstance : CountablyCompactSpace X)
  obtain ⟨x, -, hx⟩ := hc.seq_clusterPt u (Eventually.of_forall fun _ ↦ mem_univ _)
  exact frequently_compact hx

/-- Total countable compactness passes to continuous images. -/
theorem image (h : TotallyCountablyCompactSpace X) {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : TotallyCountablyCompactSpace Y := by
  intro v
  choose u hu using fun n ↦ hs (v n)
  obtain ⟨K, hk, hi⟩ := h u
  exact ⟨_, hk.image hf, hi.mono fun n hn ↦ ⟨_, hn, hu n⟩⟩

/-- Compact preimages of compact sets suffice in the reverse direction. -/
theorem preimage (h : TotallyCountablyCompactSpace Y) {f : X → Y} (hf : IsProperMap f) :
    TotallyCountablyCompactSpace X := by
  intro u
  obtain ⟨K, hk, hi⟩ := h (f ∘ u)
  exact ⟨_, hf.isCompact_preimage hk, hi⟩

/-- Homeomorphism invariance. -/
theorem invariant (e : X ≃ₜ Y) : TotallyCountablyCompactSpace X ↔
    TotallyCountablyCompactSpace Y :=
  ⟨fun h ↦ h.image e.continuous e.surjective,
    fun h ↦ h.image e.symm.continuous e.symm.surjective⟩

end TotallyCountablyCompactSpace

end TopologyByExample
