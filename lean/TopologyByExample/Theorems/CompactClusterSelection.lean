/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactClosedRefinements
public import TopologyByExample.Theorems.DeltaClosedFamilyDiagonal
public import TopologyByExample.Theorems.SigmaDiscreteCompact
import TopologyByExample.Theorems.DeltaSetSpaceLocal

/-!
# Compact sets of cluster points and subsequence selection

Restrict the closed refinement argument to a compact set which
contains a cluster point of each subsequence. Applied to the image
of the cluster set in the domain of a compact test, this proves
countable compactness of the inverse image of a sequentially closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactRefinements

variable {X K : Type*} [TopologicalSpace X] [TopologicalSpace K]

private theorem on_subset (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X) (C : Set X) :
    DeltaSetSpace C ∨ SigmaDiscreteSpace C := by
  rcases h with h | h
  · exact .inl (h.subtype C)
  · exact .inr (SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective)

/-- Forcing a limit into a prescribed compact subset. -/
theorem tendsto_into (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X)
    {Z : Set X} (hz : IsCompact Z) {u : ℕ → X}
    (hm : ∀ φ : ℕ → ℕ, StrictMono φ → ∃ x ∈ Z, MapClusterPt x atTop (u ∘ φ)) :
    ∃ x ∈ Z, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  have : CompactSpace Z := isCompact_iff_compactSpace.mp hz
  let I := {φ : ℕ → ℕ // StrictMono φ}
  have : Nonempty I := ⟨⟨id, strictMono_id⟩⟩
  let C (s : I) := (Subtype.val : Z → X) ⁻¹' closure (range (u ∘ s.val))
  by_contra hn
  refine no_family C (on_subset h Z) (fun _ ↦ isClosed_closure.preimage continuous_subtypeVal)
    (fun s ↦ ?_) fun s x ↦ ?_
  · obtain ⟨x, hx, hcl⟩ := hm s.val s.property
    exact ⟨⟨x, hx⟩, isClosed_closure.mem_of_mapClusterPt hcl
      (Eventually.of_forall fun n ↦ subset_closure (mem_range_self n))⟩
  have hnt : ¬Tendsto (u ∘ s.val) atTop (𝓝 x.val) :=
    fun ht ↦ hn ⟨x, x.property, s.val, s.property, ht⟩
  obtain ⟨V, hv, hf⟩ := not_tendsto_iff_exists_frequently_notMem.mp hnt
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨ψ, hψ, he⟩ := extraction_of_frequently_atTop hf
  refine ⟨⟨s.val ∘ ψ, s.property.comp hψ⟩, preimage_mono (closure_mono ?_), ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨ψ n, rfl⟩
  have hh : range (u ∘ (s.val ∘ ψ)) ⊆ Uᶜ :=
    range_subset_iff.mpr fun n h ↦ he n (hu h)
  exact fun h ↦ closure_minimal hh ho.isClosed_compl h hx


/-- A cluster point of a sequence in the inverse image can be chosen
in the inverse image, even when other cluster points lie outside it. -/
theorem preimage_countablyCompact [CompactSpace K] (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X)
    {f : K → X} (hf : Continuous f) {A : Set X} (ha : IsSeqClosed A) :
    IsCountablyCompact (f ⁻¹' A) := by
  refine IsCountablyCompact.of_seq_clusterPt fun v hv ↦ ?_
  obtain ⟨g, hg, hm⟩ := exists_seq_forall_of_frequently hv.frequently
  let u := v ∘ g
  let L := {z | MapClusterPt z atTop u}
  have hc : IsClosed L := isClosed_setOfPred_clusterPt
  have step (φ : ℕ → ℕ) (hφ : StrictMono φ) :
      ∃ x ∈ f '' L, MapClusterPt x atTop ((f ∘ u) ∘ φ) := by
    obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (map (u ∘ φ) atTop)
    have hz' : MapClusterPt z atTop (u ∘ φ) := hz
    exact ⟨_, mem_image_of_mem f (hz'.of_comp hφ.tendsto_atTop),
      hz'.continuousAt_comp hf.continuousAt⟩
  obtain ⟨x, ⟨z, hz, rfl⟩, φ, -, ht⟩ := tendsto_into h (hc.isCompact.image hf) step
  exact ⟨z, ha (fun n ↦ hm (φ n)) ht, MapClusterPt.of_comp hg hz⟩

/-- The trace of a sequentially closed set on a compact set is compact. -/
theorem compact_inter (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X)
    {A : Set X} (ha : IsSeqClosed A) {C : Set X} (hc : IsCompact C) :
    IsCompact (A ∩ C) := by
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have ht := (preimage_countablyCompact (K := C) h continuous_subtypeVal ha).image
    continuous_subtypeVal
  rw [image_preimage_eq_inter_range, Subtype.range_coe_subtype] at ht
  have : CountablyCompactSpace (A ∩ C : Set X) := isCountablyCompact_iff_countablyCompactSpace.mp ht
  apply isCompact_iff_compactSpace.mpr
  rcases on_subset h (A ∩ C) with hd | hs
  · exact hd.compact_of_countablyCompact
  · exact SigmaDiscreteSpace.compact_of_countablyCompact

end TopologyByExample.CompactRefinements
