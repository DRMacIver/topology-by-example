/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle053
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PeanoRecognition
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.PathToArc

/-!
# Countable dispersion from unique arcs

For each pair of basic open sets, choose a point common to all connected sets
meeting both, whenever such a point exists. For distinct points in a connected
set, the arc joining them must leave any two disjoint connected neighbourhoods.
A point of the arc outside those neighbourhoods is common to all connected sets
meeting both. Thus the countably many chosen points form a dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X]

/-- A second-countable locally path connected Hausdorff space joined by arcs and
containing no simple closed curve has a countable dispersion set. -/
public theorem hasCountableDispersionSet_of_noSimpleClosedCurve [T2Space X]
    [SecondCountableTopology X] [LocallyConnectedSpace X] [LocallyPathConnectedSpace X]
    [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X) :
    HasCountableDispersionSet X := by
  obtain ⟨B, hB, -, hb⟩ := exists_countable_basis X
  have := hB.to_subtype
  let P : Set (B × B) := {b | ∃ z : X, ∀ S : Set X, IsPreconnected S →
    (S ∩ b.1.val).Nonempty → (S ∩ b.2.val).Nonempty → z ∈ S}
  let w (b : P) := b.property.choose
  refine ⟨range w, countable_range w, ?_⟩
  intro S hs hc x hx y hy
  by_contra hxy
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := t2_separation hxy
  obtain ⟨A, ⟨ha, hxa, hac⟩, hau⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hu.mem_nhds hxu)
  obtain ⟨C, ⟨hc', hyc, hcc⟩, hcv⟩ :=
    (LocallyConnectedSpace.open_connected_basis y).mem_iff.mp (hv.mem_nhds hyv)
  have hnot : ¬ arcHull x y ⊆ U ∪ V := by
    intro h
    obtain ⟨_, -, hu', hv'⟩ := isPreconnected_arcHull hX x y U V hu hv h
      ⟨x, left_mem_arcHull x y, hxu⟩ ⟨y, right_mem_arcHull x y, hyv⟩
    exact disjoint_left.mp hd hu' hv'
  obtain ⟨z, hz, hz'⟩ := not_subset.mp hnot
  obtain ⟨L, hl, hxl, hla⟩ := hb.exists_subset_of_mem_open hxa ha
  obtain ⟨R, hr, hyr, hrc⟩ := hb.exists_subset_of_mem_open hyc hc'
  have hpair : (⟨L, hl⟩, ⟨R, hr⟩) ∈ P := by
    refine ⟨z, ?_⟩
    rintro T ht ⟨a, hat, hal⟩ ⟨c, hct, hcr⟩
    have hcon : IsPreconnected (T ∪ A ∪ C) :=
      (ht.union a hat (hla hal) hac.isPreconnected).union c (Or.inl hct)
        (hrc hcr) hcc.isPreconnected
    rcases arcHull_subset hcon (Or.inl (Or.inr hxa)) (Or.inr hyc) hz with (htz | haz) | hcz
    · exact htz
    · exact (hz' (Or.inl (hau haz))).elim
    · exact (hz' (Or.inr (hcv hcz))).elim
  let b : P := ⟨_, hpair⟩
  have hw : w b ∈ S := b.property.choose_spec S hc ⟨x, hx, hxl⟩ ⟨y, hy, hyr⟩
  exact hs hw (mem_range_self b)

/-- In a contractible normal Hausdorff space of covering dimension at most one,
an embedded circle would be a noncontractible retract. -/
public theorem noSimpleClosedCurve_of_contractible_dimAtMostOne [T2Space X] [NormalSpace X]
    [ContractibleSpace X] [DimAtMostOneSpace X] : NoSimpleClosedCurve X := by
  intro f hf
  obtain ⟨r, hr⟩ := PolishSpaces.circle_extension (f.continuous.isClosedEmbedding hf)
    (ContinuousMap.id Circle)
  apply PolishSpaces.circle_not_contractible
  rw [contractible_iff_id_nullhomotopic]
  have h : r.comp ((ContinuousMap.id X).comp f) = ContinuousMap.id Circle := ContinuousMap.ext hr
  rw [← h]
  exact ((id_nullhomotopic X).comp_left f).comp_right r

/-- A locally connected contractible Polish space of dimension at most one has a
countable dispersion set. -/
public theorem hasCountableDispersionSet_of_contractible_dimAtMostOne
    [IsCompletelyMetrizableSpace X] [SeparableSpace X] [LocallyConnectedSpace X]
    [ContractibleSpace X] [DimAtMostOneSpace X] : HasCountableDispersionSet X := by
  let := upgradeIsCompletelyMetrizable X
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have : InjectivelyPathConnectedSpace X := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  exact hasCountableDispersionSet_of_noSimpleClosedCurve
    noSimpleClosedCurve_of_contractible_dimAtMostOne

end TopologyByExample.DendriteTheory
