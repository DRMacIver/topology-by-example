/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoRelative
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Spaces.StoneCechNaturals
import Mathlib.Tactic.TypeStar

/-!
# Sequential compactness of compact subsets in coherent R₀ spaces

If a sequence in a compact set converges outside its saturation, coherence
forces its range to be compact. This lets us replace ambient subsequential
limits by limits in the compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.CoherentSpace

variable {X : Type*} [TopologicalSpace X] [CoherentSpace X] [R0Space X] {K : Set X}

private theorem compact_range {u : ℕ → X} (hk : IsCompact K) (hu : ∀ n, u n ∈ K)
    {x : X} (hx : Tendsto u atTop (𝓝 x)) (h : x ∉ saturation K) : IsCompact (range u) := by
  have hi := isCompact_inter _ _ (IsCompact.saturation hk) (isSaturated_saturation _)
    (IsCompact.saturation hx.isCompact_insert_range) (isSaturated_saturation _)
  apply isCompact_of_finite_subcover
  intro ι U ho hU
  have hs : saturation K ∩ saturation (insert x (range u)) ⊆ ⋃ i, U i := by
    rintro y ⟨hy, hy'⟩
    obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.mp hy'
    rcases hz with rfl | hz
    · have hs := (specLE_iff_specializes.mp hzy).inseparable.symm.specializes
      exact (h (isSaturated_iff_forall_specLE.mp (isSaturated_saturation K) _ hy _
        (specLE_iff_specializes.mpr hs))).elim
    exact specLE_iff_forall_isOpen.mp hzy _ (isOpen_iUnion ho) (hU hz)
  obtain ⟨t, ht⟩ := hi.elim_finite_subcover U ho hs
  exact ⟨t, fun _ hy ↦ ht ⟨subset_saturation K (range_subset_iff.mpr hu hy),
    subset_saturation _ (Or.inr hy)⟩⟩

/-- If a sequence in a compact set has a convergent subsequence in the
ambient space, it has one converging in the set itself. -/
theorem subsequence_in_compact (hk : IsCompact K) {u : ℕ → X} (hu : ∀ n, u n ∈ K)
    {x : X} {φ : ℕ → ℕ} (hφ : StrictMono φ) (hx : Tendsto (u ∘ φ) atTop (𝓝 x)) :
    ∃ y ∈ K, ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ Tendsto (u ∘ ψ) atTop (𝓝 y) := by
  by_cases h : x ∈ saturation K
  · obtain ⟨y, hy, hyx⟩ := mem_saturation_iff.mp h
    exact ⟨y, hy, φ, hφ, hx.mono_right (specLE_iff_specializes.mp hyx)⟩
  have hc := compact_range hk (fun n ↦ hu (φ n)) hx h
  have : CompactSpace (range (u ∘ φ)) := isCompact_iff_compactSpace.mp hc
  have : Countable (range (u ∘ φ)) := (countable_range _).to_subtype
  have hs : IsSeqCompact (range (u ∘ φ)) :=
    isSeqCompact_iff_seqCompactSpace.mpr seqCompactSpace_of_compactSpace_of_countable
  obtain ⟨y, ⟨n, rfl⟩, ψ, hψ, hy⟩ := hs (x := u ∘ φ) fun n ↦ mem_range_self n
  exact ⟨_, hu (φ n), φ ∘ ψ, hφ.comp hψ, hy⟩

/-- In a coherent R₀ pseudoradial space every compact set is sequentially compact. -/
theorem isSeqCompact_of_pseudoradial [RadialMore.Pseudo X] (hk : IsCompact K) :
    IsSeqCompact K := by
  intro u hu
  obtain ⟨p, -, hp⟩ := hk.isCountablyCompact.seq_clusterPt u (Eventually.of_forall hu)
  obtain ⟨x, -, φ, hφ, hx⟩ :=
    RadialMore.Pseudo.subsequence_in_open isOpen_univ (mem_univ p) hp
  exact subsequence_in_compact hk hu hφ hx

/-- In a coherent R₀ sequentially compact space every compact set is sequentially compact. -/
theorem isSeqCompact_of_seqCompactSpace [SeqCompactSpace X] (hk : IsCompact K) :
    IsSeqCompact K := by
  intro u hu
  obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq u
  exact subsequence_in_compact hk hu hφ hx

omit [CoherentSpace X] [R0Space X] in
private theorem no_beta (hs : ∀ K : Set X, IsCompact K → IsSeqCompact K) :
    ¬ ContainsBetaNat X := by
  intro h
  obtain ⟨f, hf⟩ := h.out
  have hc := hs _ (isCompact_univ.image hf.continuous)
  apply StoneCechNaturals.not_seqCompactSpace
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨_, ⟨p, -, rfl⟩, φ, hφ, hy⟩ := hc (x := f ∘ u) fun n ↦ ⟨u n, trivial, rfl⟩
  exact ⟨p, mem_univ p, φ, hφ, hf.tendsto_nhds_iff.mpr hy⟩

/-- A coherent R₀ pseudoradial space cannot contain a copy of βℕ. -/
theorem not_containsBetaNat_of_pseudoradial [RadialMore.Pseudo X] : ¬ ContainsBetaNat X :=
  no_beta fun _ ↦ isSeqCompact_of_pseudoradial

/-- A coherent R₀ sequentially compact space cannot contain a copy of βℕ. -/
theorem not_containsBetaNat_of_seqCompactSpace [SeqCompactSpace X] : ¬ ContainsBetaNat X :=
  no_beta fun _ ↦ isSeqCompact_of_seqCompactSpace

end TopologyByExample.CoherentSpace
