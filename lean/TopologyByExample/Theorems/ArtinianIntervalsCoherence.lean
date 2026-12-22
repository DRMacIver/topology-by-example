/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianIntervalsCovers
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.TinyBundle012
import Mathlib.Tactic.TypeStar

/-!
# Coherence of the interval space

The principal neighbourhoods of the two singleton intervals at the
same point intersect in exactly the intervals ending strictly earlier.
Compactness of these intersections forces finiteness of every proper
initial segment of a well-order, by induction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PairedInterval

variable {A : Type*} [LinearOrder A]

private theorem saturated (x : PairedInterval A) : saturation {x} = Iic x := by
  rw [saturation_singleton_eq]
  ext y
  exact specLE_iff_specializes.trans spec

/-- The common part of the two principal neighbourhoods over a point
projects onto the strict initial segment below it. -/
theorem diagonal_inter (i : A) :
    hi '' (Iic (diagonal false i) ∩ Iic (diagonal true i)) = Iio i := by
  refine Subset.antisymm ?_ ?_
  · rintro _ ⟨x, ⟨hl, hr⟩, rfl⟩
    rcases (le_iff.mp hl).2.2 with hs | hs
    · exact (le_iff.mp hr).2.2.resolve_left fun ht ↦ Bool.false_ne_true (hs.symm.trans ht)
    exact hs
  intro t ht
  exact ⟨diagonal false t, ⟨le_of_gap ht, le_of_gap ht⟩, rfl⟩

variable [TopologicalSpace A] [Topology.IsLowerSet A]

private theorem compact_Iio [CoherentSpace (PairedInterval A)] (i : A) :
    IsCompact (Iio i) := by
  have h (x y : PairedInterval A) : IsCompact (Iic x ∩ Iic y) := by
    rw [← saturated, ← saturated]
    exact CoherentSpace.isCompact_inter _ _ (isCompact_saturation_singleton _)
      (isSaturated_saturation _) (isCompact_saturation_singleton _) (isSaturated_saturation _)
  rw [← diagonal_inter]
  exact (h _ _).image continuous_hi

private theorem finite_Iic [WellFoundedLT A] [CoherentSpace (PairedInterval A)] (i : A) :
    (Iic i).Finite := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have ho (j : A) : IsOpen (Iic j) :=
      Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr fun _ _ h ht ↦ h.trans ht
    have hc : Iio i ⊆ ⋃ t ∈ Iio i, Iic t := fun x hx ↦ mem_biUnion hx le_rfl
    obtain ⟨F, hs, hf, hh⟩ := (compact_Iio i).elim_finite_subcover_image (fun j _ ↦ ho j) hc
    rw [← insert_Iio]
    exact ((hf.biUnion fun j hj ↦ ih j (hs hj)).subset hh).insert _

/-- Over a well-order the interval space is coherent precisely when the
well-order is locally finite in the lower set topology. -/
theorem coherent_iff [WellFoundedLT A] :
    CoherentSpace (PairedInterval A) ↔ LocallyFiniteSpace A := by
  constructor
  · refine fun _ ↦ ⟨fun i ↦ ⟨Iic i, ?_, finite_Iic i⟩⟩
    rw [Topology.IsLowerSet.nhds_eq_principal_Iic]
    exact Filter.mem_principal.mpr subset_rfl
  intro h
  have : LocallyFiniteSpace (PairedInterval A) := locallyFinite_iff.mpr h
  have : AnticompactSpace (PairedInterval A) := LocallyFiniteSpace.anticompact
  exact coherentSpace_of_anticompactSpace

end TopologyByExample.PairedInterval
