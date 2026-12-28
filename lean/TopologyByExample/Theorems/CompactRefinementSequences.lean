/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactClosedRefinements
public import TopologyByExample.Theorems.SigmaVisits
import all TopologyByExample.Theorems.SigmaVisits
import TopologyByExample.Theorems.DeltaSetSpaceLocal

/-!
# Sequential compactness in compact Δ-spaces and σ-discrete spaces

Apply the closed refinement theorem to closures of subsequence ranges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CompactRefinements

variable {X : Type*} [TopologicalSpace X]

/-- Compactness suffices to obtain convergent subsequences. -/
theorem seqCompact [CompactSpace X] (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X) :
    SeqCompactSpace X := by
  constructor
  intro u _
  by_contra hno
  let I := {φ : ℕ → ℕ // StrictMono φ}
  have : Nonempty I := ⟨⟨id, strictMono_id⟩⟩
  let C (s : I) := closure (range (u ∘ s.val))
  refine no_family C h (fun _ ↦ isClosed_closure)
    (fun s ↦ ⟨_, subset_closure (mem_range_self 0)⟩) fun s x ↦ ?_
  have hnt : ¬ Tendsto (u ∘ s.val) atTop (𝓝 x) :=
    fun ht ↦ hno ⟨x, mem_univ _, s.val, s.property, ht⟩
  obtain ⟨V, hv, hf⟩ := not_tendsto_iff_exists_frequently_notMem.mp hnt
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨ψ, hψ, he⟩ := extraction_of_frequently_atTop hf
  refine ⟨⟨s.val ∘ ψ, s.property.comp hψ⟩, closure_mono ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨ψ n, rfl⟩
  · have hh : range (u ∘ (s.val ∘ ψ)) ⊆ Uᶜ :=
      range_subset_iff.mpr fun n h ↦ he n (hu h)
    exact fun h ↦ closure_minimal hh ho.isClosed_compl h hx

private theorem compact_subsets (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X)
    (K : Set X) (hk : IsCompact K) : SeqCompactSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  apply seqCompact
  rcases h with h | h
  · exact .inl (h.subtype K)
  · exact .inr (SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective)

/-- Use a compact witness containing a subsequence. -/
theorem totally (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X)
    (ht : TotallyCountablyCompactSpace X) : SeqCompactSpace X :=
  TotallyCountablyCompactSpace.seqCompact_of_compacta ht (compact_subsets h)

/-- Use a compact witness meeting infinitely many open sets. -/
theorem selective (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X)
    (ht : WeaklyCompactBoundedSpace X) : SelectivelySequentiallyPseudocompactSpace X :=
  ht.selectivelySequential (compact_subsets h)

end TopologyByExample.CompactRefinements
