/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Anticompactness and Alexandrov spaces

In an anticompact space, convergent sequences have finite range and compact neighbourhoods
are finite. Either sequentiality or weak local compactness therefore makes the space Alexandrov.
No separation assumption is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*}

/-- A filter containing a finite set is closed under arbitrary intersections. -/
private theorem sInter_mem_of_finite_mem {F : Filter X} {K : Set X} (hK : K.Finite)
    (hKF : K ∈ F) {S : Set (Set X)} (hS : ∀ U ∈ S, U ∈ F) : ⋂₀ S ∈ F := by
  have hf : (𝒫 K ∩ F.sets).Finite := hK.powerset.subset inter_subset_left
  have hm := (Filter.sInter_mem hf (f := F)).2 fun _ h ↦ h.2
  refine mem_of_superset hm fun x hx U hU ↦ ?_
  exact (hx (K ∩ U) ⟨inter_subset_left, inter_mem hKF (hS U hU)⟩).2

variable [TopologicalSpace X]

/-- An anticompact space cannot contain an injective convergent sequence. -/
theorem not_hasNontrivialConvergentSequence_of_anticompactSpace [AnticompactSpace X] :
    ¬HasNontrivialConvergentSequence X := by
  rintro ⟨u, x, hu, hx⟩
  exact infinite_range_of_injective hu
    ((AnticompactSpace.finite_of_isCompact _ hx.isCompact_insert_range).subset
      (subset_insert x _))

/-- Without injective convergent sequences, every convergent sequence has finite range. -/
private theorem finite_range_of_tendsto {u : ℕ → X} {x : X}
    (h : ¬HasNontrivialConvergentSequence X) (hu : Tendsto u atTop (𝓝 x)) :
    (range u).Finite := by
  by_contra hi
  have : Infinite (range u) := Set.infinite_coe_iff.mpr hi
  let e := Infinite.natEmbedding (range u)
  choose φ hφ using fun n ↦ (e n).property
  have hinj : Function.Injective (u ∘ φ) := by
    intro i j hij
    exact e.injective (Subtype.ext ((hφ i).symm.trans (hij.trans (hφ j))))
  have ht : Tendsto φ atTop atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact (Function.Injective.of_comp hinj).tendsto_cofinite
  exact h ⟨u ∘ φ, x, hinj, hu.comp ht⟩

/-- A sequential space without injective convergent sequences is Alexandrov. -/
theorem alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence
    [SequentialSpace X] (h : ¬HasNontrivialConvergentSequence X) : AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    refine isClosed_compl_iff.mp (IsSeqClosed.isClosed fun u x hu hx hxs ↦ ?_)
    have hm : ⋂₀ S ∈ map u atTop :=
      sInter_mem_of_finite_mem (finite_range_of_tendsto h hx) range_mem_map
        fun U hU ↦ hx ((hS U hU).mem_nhds (hxs U hU))
    obtain ⟨n, hn⟩ := (eventually_mem_set.mpr (mem_map.mp hm)).exists
    exact hu n hn

/-- Sequential anticompact spaces are Alexandrov. -/
theorem alexandrovDiscrete_of_anticompactSpace_of_sequentialSpace
    [AnticompactSpace X] [SequentialSpace X] : AlexandrovDiscrete X :=
  alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence
    not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- Weak local compactness gives a finite neighbourhood at every point of an anticompact
space, so arbitrary intersections of open sets are open. -/
theorem alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
    [AnticompactSpace X] [WeaklyLocallyCompactSpace X] : AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
    exact sInter_mem_of_finite_mem (AnticompactSpace.finite_of_isCompact _ hK) hKx
      fun U hU ↦ (hS U hU).mem_nhds (hx U hU)

/-- A sequentially compact anticompact space is finite. -/
theorem finite_of_anticompactSpace_of_seqCompactSpace
    [AnticompactSpace X] [SeqCompactSpace X] : Finite X := by
  by_contra hi
  have : Infinite X := not_finite_iff_infinite.mp hi
  let e := Infinite.natEmbedding X
  obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq e
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace
    ⟨e ∘ φ, x, e.injective.comp hφ.injective, hx⟩

end TopologyByExample
