/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointQuotient
public import TopologyByExample.Theorems.PseudocompactMeta
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.TinyBundle010
import TopologyByExample.Theorems.SparseTwin044

/-!
# Compactness tests on the closed points

An open family covers the whole space as soon as it covers the closed points,
provided every point has a closed specialisation. A continuous choice of closed
specialisations lets us use pseudocompactness on that subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ClosedPointRetraction

variable {X : Type*} [TopologicalSpace X] (h : ClosedPointRetraction X)

include h

/-- The closed points form a completely regular space under weak local compactness. -/
theorem completelyRegular [WeaklyLocallyCompactSpace X] : CompletelyRegularSpace (Points X) := by
  have := h.t2
  have := h.weaklyLocallyCompact
  exact completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace

variable [PseudocompactSpace X]

/-- A pseudocompact metacompact space with this retraction is compact provided
each point has a compact neighbourhood. -/
theorem compact [WeaklyLocallyCompactSpace X] [MetacompactSpace X] : CompactSpace X := by
  have := h.completelyRegular
  have := PseudocompactSpace.of_surjective h.continuous h.surjective
  have := metacompactSpace_of_retract continuous_subtypeVal h.continuous h.fixes
  have : CompactSpace (Points X) := compactSpace_of_pseudocompact_metacompact
  exact h.compactSpace

/-- Only finitely many members of a locally finite open refinement can meet
the closed points. These members suffice to cover the whole space. -/
theorem countablyCompact [WeaklyLocallyCompactSpace X] [CountablyParacompactSpace X] :
    CountablyCompactSpace X := by
  classical
  have := h.completelyRegular
  have := PseudocompactSpace.of_surjective h.continuous h.surjective
  refine ⟨isCountablyCompact_iff_countable_open_cover.mpr fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hcov, hlf, hsub⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range U) (countable_range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  have hfin := finite_nonempty_locallyFinite_open
    (hlf.preimage_continuous (show Continuous (Subtype.val : Points X → X) from
      continuous_subtypeVal)) (fun v ↦ (hv _ v.property).preimage continuous_subtypeVal)
  have href (v : V) : ∃ i, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hsub _ v.property
    exact ⟨i, hi⟩
  choose f hf using href
  refine ⟨hfin.toFinset.image f, fun x _ ↦ ?_⟩
  obtain ⟨v, hvV, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ (h.r x).val : (h.r x).val ∈ ⋃₀ V)
  let w : V := ⟨v, hvV⟩
  exact mem_iUnion₂.mpr ⟨f w, Finset.mem_image.mpr ⟨w, hfin.mem_toFinset.mpr ⟨h.r x, hx⟩, rfl⟩,
    hf w ((h.specializes x).mem_open (hv v hvV) hx)⟩

omit h

section Metacompact

variable [MetacompactSpace X]

/-- With compact point closures, pseudonormality supplies a retraction. -/
theorem compact_of_t0_pseudonormal [LocallyRelativelyCompactSpace X] [T0Space X]
    [PseudonormalSpace X] : CompactSpace X :=
  (of_t0_pseudonormal (X := X)).some.compact

/-- In the presence of compact neighbourhood closures, collectionwise
Hausdorffness suffices for the compactness test. -/
theorem compact_of_t0_collectionwiseHausdorff [LocallyRelativelyCompactSpace X] [T0Space X]
    [CollectionwiseHausdorffSpace X] : CompactSpace X :=
  (of_t0_collectionwiseHausdorff (X := X)).some.compact

/-- A pseudonormal D-space needs only compact neighbourhoods. -/
theorem compact_of_dSpace_pseudonormal [WeaklyLocallyCompactSpace X]
    [PseudonormalSpace X] (hd : VanDouwenDSpace X) : CompactSpace X :=
  (of_dSpace_pseudonormal hd).some.compact

/-- The D-space argument using collectionwise Hausdorffness. -/
theorem compact_of_dSpace_collectionwiseHausdorff [LocallyRelativelyCompactSpace X]
    [CollectionwiseHausdorffSpace X] (hd : VanDouwenDSpace X) : CompactSpace X :=
  (of_dSpace_collectionwiseHausdorff hd).some.compact

end Metacompact

/-- The countably paracompact case with pseudonormality and compact point closures. -/
theorem countablyCompact_of_t0_pseudonormal [CountablyParacompactSpace X] [T0Space X]
    [PseudonormalSpace X] [LocallyRelativelyCompactSpace X] : CountablyCompactSpace X :=
  (of_t0_pseudonormal (X := X)).some.countablyCompact

/-- The countably paracompact case with pseudonormality and the D-space property. -/
theorem countablyCompact_of_dSpace_pseudonormal [CountablyParacompactSpace X]
    [WeaklyLocallyCompactSpace X] [PseudonormalSpace X] (hd : VanDouwenDSpace X) :
    CountablyCompactSpace X :=
  (of_dSpace_pseudonormal hd).some.countablyCompact

end TopologyByExample.ClosedPointRetraction
