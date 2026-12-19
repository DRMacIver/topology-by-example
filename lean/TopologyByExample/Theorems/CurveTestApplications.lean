/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCurveTests
import all TopologyByExample.Theorems.DispersionTargets
import TopologyByExample.Theorems.LeafBundle027

/-!
# Finding closed specialisations for compact tests

Covering properties, the fixed point property and finiteness of the orbit
order give several ways of applying the compact tests for homotopy and
homology. A countable dispersion set also limits how many members of an
open cover are needed on a point closure with no closed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.CompactCurveTests

open CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X]

/-- A point closure with no closed point is covered as soon as the points
of its intersection with a dispersion set are covered. -/
theorem ofCountable [T0Space X] [CountablyMetacompactSpace X] [HasCountableDispersionSet X]
    (x : X) : ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y := by
  classical
  by_contra! hn
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  let K := closure ({x} : Set X)
  have hit (y : X) (hy : y ∈ K) : ∃ z ∈ D ∩ K, y ⤳ z := by
    by_contra! h
    have ha (z : X) (hz : y ⤳ z) : z ∈ Dᶜ := fun hD ↦
      h z ⟨hD, hz.mem_closed isClosed_closure hy⟩ hz
    refine hn y (isClosed_of_closure_subset fun z hz ↦ ?_) (specializes_iff_mem_closure.mpr hy)
    have hyz := specializes_iff_mem_closure.mpr hz
    exact (DispersionTargets.eq_of_specializes hyz hd (ha y specializes_rfl) (ha z hyz)).symm
  have hk : IsCompact K := by
    apply isCompact_of_finite_subcover
    intro ι U ho hu
    have : Countable ↥(D ∩ K) := (hc.mono inter_subset_left).to_subtype
    choose f hf using fun z : ↥(D ∩ K) ↦ mem_iUnion.mp (hu z.property.2)
    have hsub : K ⊆ ⋃ z, U (f z) := by
      intro y hy
      obtain ⟨z, hz, hyz⟩ := hit y hy
      exact mem_iUnion.mpr ⟨⟨z, hz⟩, hyz.mem_open (ho _) (hf _)⟩
    have hcK := isCountablyCompact_closure_singleton_of_countablyMetacompact x
    obtain ⟨s, hs⟩ := hcK.elim_finite_subcover (fun z ↦ ho (f z)) hsub
    refine ⟨s.image f, fun y hy ↦ ?_⟩
    obtain ⟨z, hz, hu⟩ := mem_iUnion₂.mp (hs hy)
    exact mem_iUnion₂.mpr ⟨f z, Finset.mem_image_of_mem f hz, hu⟩
  obtain ⟨p, hp, hp'⟩ := closedPoint_of_compact_closure_singleton x hk
  exact hn p hp' (specializes_iff_mem_closure.mpr hp)

private theorem ofCriteria (h : ClosureCriteria X) (x : X) :
    ∃ p : X, IsClosed ({p} : Set X) ∧ x ⤳ p := by
  obtain ⟨p, hp, hc⟩ := h.pts x
  exact ⟨p, hc, specializes_iff_mem_closure.mpr hp⟩

private theorem ofFixed [FixedPointProperty X] (x : X) :
    ∃ p : X, IsClosed ({p} : Set X) ∧ x ⤳ p := by
  obtain ⟨p, hp, hc⟩ := FixedPointProperty.closed_specialization x
  exact ⟨p, hc, hp⟩

private theorem ofLayers [T0Space X] [CountablyMetacompactSpace X]
    [CountableDimensionalSpace X] (x : X) : ∃ p : X, IsClosed ({p} : Set X) ∧ x ⤳ p := by
  obtain ⟨p, hc, hp⟩ := closedPoint_of_countablyMetacompact_countableDimensional x
  exact ⟨p, hc, specializes_iff_mem_closure.mpr hp⟩

private theorem ofLocal [T0Space X] [LocallyRelativelyCompactSpace X] (x : X) :
    ∃ p : X, IsClosed ({p} : Set X) ∧ x ⤳ p := by
  obtain ⟨p, hp, hc⟩ := closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_locallyRelativelyCompact x)
  exact ⟨p, hc, specializes_iff_mem_closure.mpr hp⟩

namespace CollectionwiseOne

variable [CollectionwiseHausdorffSpace X] [DimAtMostOneSpace X]

section

variable [T0Space X] [SubmetacompactSpace X]

/-- Asphericity from submetacompactness. -/
theorem aspherical_submeta : AsphericalSpace X :=
  aspherical (.inl inferInstance) (.inl inferInstance) (ofCriteria ClosureCriteria.submeta)

/-- Torsion-free fundamental groups from submetacompactness. -/
theorem torsionFree_submeta : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inl inferInstance) (.inl inferInstance) (ofCriteria ClosureCriteria.submeta)

/-- Torsion-free homology from submetacompactness. -/
theorem homology_submeta : TorsionFreeHomologySpace X :=
  homology (.inl inferInstance) (.inl inferInstance) (ofCriteria ClosureCriteria.submeta)

end

section

variable [T0Space X] [MetaLindelofSpace X] [CountablyMetacompactSpace X]

/-- Asphericity from the two covering conditions. -/
theorem aspherical_meta : AsphericalSpace X :=
  aspherical (.inl inferInstance) (.inl inferInstance) (ofCriteria ClosureCriteria.metaLindelof)

/-- Torsion-free fundamental groups from the two covering conditions. -/
theorem torsionFree_meta : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inl inferInstance) (.inl inferInstance) (ofCriteria ClosureCriteria.metaLindelof)

/-- Torsion-free homology from the two covering conditions. -/
theorem homology_meta : TorsionFreeHomologySpace X :=
  homology (.inl inferInstance) (.inl inferInstance) (ofCriteria ClosureCriteria.metaLindelof)

end

section

variable [T0Space X] [CountablyMetacompactSpace X] [CountableDimensionalSpace X]

/-- Asphericity from the countable bound on chains. -/
theorem aspherical_layers : AsphericalSpace X :=
  aspherical (.inl inferInstance) (.inl inferInstance) ofLayers

/-- Torsion-free fundamental groups from the countable bound on chains. -/
theorem torsionFree_layers : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inl inferInstance) (.inl inferInstance) ofLayers

/-- Torsion-free homology from the countable bound on chains. -/
theorem homology_layers : TorsionFreeHomologySpace X :=
  homology (.inl inferInstance) (.inl inferInstance) ofLayers

end

section

/-- Asphericity from closed discrete kernels. -/
theorem aspherical_dSpace (hd : VanDouwenDSpace X) : AsphericalSpace X :=
  aspherical (.inl inferInstance) (.inl inferInstance) (ofCriteria (ClosureCriteria.dSpace hd))

/-- Torsion-free fundamental groups from closed discrete kernels. -/
theorem torsionFree_dSpace (hd : VanDouwenDSpace X) : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inl inferInstance) (.inl inferInstance) (ofCriteria (ClosureCriteria.dSpace hd))

/-- Torsion-free homology from closed discrete kernels. -/
theorem homology_dSpace (hd : VanDouwenDSpace X) : TorsionFreeHomologySpace X :=
  homology (.inl inferInstance) (.inl inferInstance) (ofCriteria (ClosureCriteria.dSpace hd))

end

section

variable [FixedPointProperty X]

/-- Asphericity from the fixed point property. -/
theorem aspherical_fixed : AsphericalSpace X :=
  aspherical (.inl inferInstance) (.inl inferInstance) ofFixed

/-- Torsion-free fundamental groups from the fixed point property. -/
theorem torsionFree_fixed : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inl inferInstance) (.inl inferInstance) ofFixed

/-- Torsion-free homology from the fixed point property. -/
theorem homology_fixed : TorsionFreeHomologySpace X :=
  homology (.inl inferInstance) (.inl inferInstance) ofFixed

end

section

variable [T0Space X] [FinitelyManyOrbitsSpace X] [TorsionHomeomorphismGroup X]

/-- Asphericity from finite orbit height. -/
theorem aspherical_orbits : AsphericalSpace X :=
  aspherical (.inl inferInstance) (.inl inferInstance) OrbitCovers.points

/-- Torsion-free fundamental groups from finite orbit height. -/
theorem torsionFree_orbits : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inl inferInstance) (.inl inferInstance) OrbitCovers.points

/-- Torsion-free homology from finite orbit height. -/
theorem homology_orbits : TorsionFreeHomologySpace X :=
  homology (.inl inferInstance) (.inl inferInstance) OrbitCovers.points

end

section

variable [T0Space X] [LocallyRelativelyCompactSpace X]

/-- Asphericity from compact point closures. -/
theorem aspherical_localCompact : AsphericalSpace X :=
  aspherical (.inl inferInstance) (.inl inferInstance) ofLocal

/-- Torsion-free fundamental groups from compact point closures. -/
theorem torsionFree_localCompact : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inl inferInstance) (.inl inferInstance) ofLocal

/-- Torsion-free homology from compact point closures. -/
theorem homology_localCompact : TorsionFreeHomologySpace X :=
  homology (.inl inferInstance) (.inl inferInstance) ofLocal

end

end CollectionwiseOne

namespace PseudoOne

variable [PseudonormalSpace X] [DimAtMostOneSpace X]

section

variable [FixedPointProperty X]

/-- Asphericity from the fixed point property. -/
theorem aspherical_fixed : AsphericalSpace X :=
  aspherical (.inr inferInstance) (.inl inferInstance) ofFixed

/-- Torsion-free fundamental groups from the fixed point property. -/
theorem torsionFree_fixed : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inr inferInstance) (.inl inferInstance) ofFixed

/-- Torsion-free homology from the fixed point property. -/
theorem homology_fixed : TorsionFreeHomologySpace X :=
  homology (.inr inferInstance) (.inl inferInstance) ofFixed

end

section

variable [T0Space X] [LocallyRelativelyCompactSpace X]

/-- Asphericity from compact point closures. -/
theorem aspherical_localCompact : AsphericalSpace X :=
  aspherical (.inr inferInstance) (.inl inferInstance) ofLocal

/-- Torsion-free fundamental groups from compact point closures. -/
theorem torsionFree_localCompact : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inr inferInstance) (.inl inferInstance) ofLocal

/-- Torsion-free homology from compact point closures. -/
theorem homology_localCompact : TorsionFreeHomologySpace X :=
  homology (.inr inferInstance) (.inl inferInstance) ofLocal

end

end PseudoOne

namespace CollectionwiseDispersion

variable [CollectionwiseHausdorffSpace X] [HasCountableDispersionSet X]

section

/-- Asphericity from closed discrete kernels. -/
theorem aspherical_dSpace (hd : VanDouwenDSpace X) : AsphericalSpace X :=
  aspherical (.inl inferInstance) (.inr inferInstance) (ofCriteria (ClosureCriteria.dSpace hd))

/-- Torsion-free fundamental groups from closed discrete kernels. -/
theorem torsionFree_dSpace (hd : VanDouwenDSpace X) : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inl inferInstance) (.inr inferInstance) (ofCriteria (ClosureCriteria.dSpace hd))

/-- Torsion-free homology from closed discrete kernels. -/
theorem homology_dSpace (hd : VanDouwenDSpace X) : TorsionFreeHomologySpace X :=
  homology (.inl inferInstance) (.inr inferInstance) (ofCriteria (ClosureCriteria.dSpace hd))

end

section

variable [FixedPointProperty X]

/-- Asphericity from the fixed point property. -/
theorem aspherical_fixed : AsphericalSpace X :=
  aspherical (.inl inferInstance) (.inr inferInstance) ofFixed

/-- Torsion-free fundamental groups from the fixed point property. -/
theorem torsionFree_fixed : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inl inferInstance) (.inr inferInstance) ofFixed

/-- Torsion-free homology from the fixed point property. -/
theorem homology_fixed : TorsionFreeHomologySpace X :=
  homology (.inl inferInstance) (.inr inferInstance) ofFixed

end

section

variable [T0Space X] [FinitelyManyOrbitsSpace X] [TorsionHomeomorphismGroup X]

/-- Asphericity from finite orbit height. -/
theorem aspherical_orbits : AsphericalSpace X :=
  aspherical (.inl inferInstance) (.inr inferInstance) OrbitCovers.points

/-- Torsion-free fundamental groups from finite orbit height. -/
theorem torsionFree_orbits : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inl inferInstance) (.inr inferInstance) OrbitCovers.points

/-- Torsion-free homology from finite orbit height. -/
theorem homology_orbits : TorsionFreeHomologySpace X :=
  homology (.inl inferInstance) (.inr inferInstance) OrbitCovers.points

end

section

variable [T0Space X] [LocallyRelativelyCompactSpace X]

/-- Asphericity from compact point closures. -/
theorem aspherical_localCompact : AsphericalSpace X :=
  aspherical (.inl inferInstance) (.inr inferInstance) ofLocal

/-- Torsion-free fundamental groups from compact point closures. -/
theorem torsionFree_localCompact : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inl inferInstance) (.inr inferInstance) ofLocal

/-- Torsion-free homology from compact point closures. -/
theorem homology_localCompact : TorsionFreeHomologySpace X :=
  homology (.inl inferInstance) (.inr inferInstance) ofLocal

end

section

variable [T0Space X] [CountablyMetacompactSpace X]

/-- Asphericity from countable metacompactness. -/
theorem aspherical_countable : AsphericalSpace X :=
  aspherical (.inl inferInstance) (.inr inferInstance) ofCountable

/-- Torsion-free fundamental groups from countable metacompactness. -/
theorem torsionFree_countable : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inl inferInstance) (.inr inferInstance) ofCountable

/-- Torsion-free homology from countable metacompactness. -/
theorem homology_countable : TorsionFreeHomologySpace X :=
  homology (.inl inferInstance) (.inr inferInstance) ofCountable

end

end CollectionwiseDispersion

namespace PseudoDispersion

variable [PseudonormalSpace X] [HasCountableDispersionSet X]

section

/-- Asphericity from closed discrete kernels. -/
theorem aspherical_dSpace (hd : VanDouwenDSpace X) : AsphericalSpace X :=
  aspherical (.inr inferInstance) (.inr inferInstance) (ofCriteria (ClosureCriteria.dSpace hd))

/-- Torsion-free fundamental groups from closed discrete kernels. -/
theorem torsionFree_dSpace (hd : VanDouwenDSpace X) : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inr inferInstance) (.inr inferInstance) (ofCriteria (ClosureCriteria.dSpace hd))

/-- Torsion-free homology from closed discrete kernels. -/
theorem homology_dSpace (hd : VanDouwenDSpace X) : TorsionFreeHomologySpace X :=
  homology (.inr inferInstance) (.inr inferInstance) (ofCriteria (ClosureCriteria.dSpace hd))

end

section

variable [FixedPointProperty X]

/-- Asphericity from the fixed point property. -/
theorem aspherical_fixed : AsphericalSpace X :=
  aspherical (.inr inferInstance) (.inr inferInstance) ofFixed

/-- Torsion-free fundamental groups from the fixed point property. -/
theorem torsionFree_fixed : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inr inferInstance) (.inr inferInstance) ofFixed

/-- Torsion-free homology from the fixed point property. -/
theorem homology_fixed : TorsionFreeHomologySpace X :=
  homology (.inr inferInstance) (.inr inferInstance) ofFixed

end

section

variable [T0Space X] [FinitelyManyOrbitsSpace X] [TorsionHomeomorphismGroup X]

/-- Asphericity from finite orbit height. -/
theorem aspherical_orbits : AsphericalSpace X :=
  aspherical (.inr inferInstance) (.inr inferInstance) OrbitCovers.points

/-- Torsion-free fundamental groups from finite orbit height. -/
theorem torsionFree_orbits : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inr inferInstance) (.inr inferInstance) OrbitCovers.points

/-- Torsion-free homology from finite orbit height. -/
theorem homology_orbits : TorsionFreeHomologySpace X :=
  homology (.inr inferInstance) (.inr inferInstance) OrbitCovers.points

end

section

variable [T0Space X] [LocallyRelativelyCompactSpace X]

/-- Asphericity from compact point closures. -/
theorem aspherical_localCompact : AsphericalSpace X :=
  aspherical (.inr inferInstance) (.inr inferInstance) ofLocal

/-- Torsion-free fundamental groups from compact point closures. -/
theorem torsionFree_localCompact : TorsionFreeFundamentalGroupSpace X :=
  torsionFree (.inr inferInstance) (.inr inferInstance) ofLocal

/-- Torsion-free homology from compact point closures. -/
theorem homology_localCompact : TorsionFreeHomologySpace X :=
  homology (.inr inferInstance) (.inr inferInstance) ofLocal

end

end PseudoDispersion

end TopologyByExample.CompactCurveTests
