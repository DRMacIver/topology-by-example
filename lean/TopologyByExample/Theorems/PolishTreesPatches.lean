/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcDimension
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.LeafBundle029
import Mathlib.Analysis.Convex.PathConnected

/-!
# Closed covers of spaces with countable dispersion

A countable closed cover by compact or connected locally connected pieces
suffices for the dimension bound on contractible Polish spaces with
countable dispersion. We also count the path components of an arbitrary
subset which meet its interior.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a nontrivial path connected Hausdorff space with a countable dispersion set,
only countably many path components of any subset meet its interior. -/
public theorem countable_pathComponentIn_interior [T2Space X] [PathConnectedSpace X]
    [Nontrivial X] [HasCountableDispersionSet X] (F : Set X) :
    (pathComponentIn F '' interior F).Countable := by
  obtain ⟨D, hd, hc⟩ := HasCountableDispersionSet.exists_set (X := X)
  refine (hd.image (pathComponentIn F)).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  by_contra hn
  have hs : pathComponentIn F x ⊆ Dᶜ :=
    fun y hy hy' ↦ hn ⟨y, hy', pathComponentIn_congr hy⟩
  have he := hc _ hs (isPathConnected_pathComponentIn
    (interior_subset hx)).isConnected.isPreconnected
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨p⟩ := PathConnectedSpace.joined x y
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have ho : IsOpen (p ⁻¹' {x}) := by
    refine isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
    have htx : p t = x := ht
    have hti : t ∈ p ⁻¹' interior F := by
      change p t ∈ interior F
      rwa [htx]
    have hFo : IsOpen (interior F) := isOpen_interior
    have hu := (hFo.preimage p.continuous).pathComponentIn t
    apply Filter.mem_of_superset (hu.mem_nhds (mem_pathComponentIn_self hti))
    intro s hst
    have h : JoinedIn F (p t) (p s) :=
      ((show JoinedIn (p ⁻¹' interior F) t s from hst).map p.continuous.continuousOn).mono
        ((image_preimage_subset _ _).trans interior_subset)
    rw [htx] at h
    exact he h (mem_pathComponentIn_self (interior_subset hx))
  have hu : p ⁻¹' ({x} : Set X) = univ :=
    IsClopen.eq_univ ⟨isClosed_singleton.preimage p.continuous, ho⟩ ⟨0, p.source⟩
  have h1 : p 1 = x := show (1 : I) ∈ p ⁻¹' ({x} : Set X) from hu.symm ▸ mem_univ _
  exact hy (p.target.symm.trans h1)

/-- For a completely metrizable space with countable dispersion and without a circle,
a countable closed cover by compact or connected locally connected pieces gives
covering dimension at most one. -/
public theorem NoSimpleClosedCurve.dimAtMostOne_of_closed_cover
    [IsCompletelyMetrizableSpace X] [SeparableSpace X] [HasCountableDispersionSet X]
    (hX : NoSimpleClosedCurve X) (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (hu : ⋃ n, F n = univ)
    (hp : ∀ n, IsCompact (F n) ∨ (ConnectedSpace (F n) ∧ LocallyConnectedSpace (F n))) :
    DimAtMostOneSpace X := by
  let := upgradeIsCompletelyMetrizable X
  refine ⟨PolishSpaces.coveringDimLe_of_iUnion_isClosed F hc hu ?_⟩
  intro n
  rcases hp n with h | ⟨hconn, hlc⟩
  · have : CompactSpace (F n) := isCompact_iff_compactSpace.mp h
    have : HasCountableDispersionSet (F n) := PolishSpaces.hasCountableDispersionSet_subspace _
    exact PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne.out
  have : IsCompletelyMetrizableSpace (F n) := (hc n).isCompletelyMetrizableSpace
  have : LocallyPathConnectedSpace (F n) :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have : PathConnectedSpace (F n) := PathConnectedSpace.of_locallyPathConnectedSpace
  have : InjectivelyPathConnectedSpace (F n) :=
    injectivelyPathConnectedSpace_of_t2_pathPreconnected
  have hnc : NoSimpleClosedCurve (F n) :=
    fun f hf ↦ hX ((ContinuousMap.subtypeVal _).comp f) (Subtype.val_injective.comp hf)
  obtain ⟨r⟩ := (inferInstance : Nonempty (F n))
  exact (DendriteTheory.dimAtMostOne_of_noSimpleClosedCurve hnc r).out

/-- The dimension bound for contractible Polish spaces with countable dispersion
under a countable closed cover by compact or connected locally connected pieces. -/
public theorem DendriteTheory.dimAtMostOne_of_contractible_cds_closed_cover
    [IsCompletelyMetrizableSpace X] [SeparableSpace X] [HasCountableDispersionSet X]
    [ContractibleSpace X] (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (hu : ⋃ n, F n = univ)
    (hp : ∀ n, IsCompact (F n) ∨ (ConnectedSpace (F n) ∧ LocallyConnectedSpace (F n))) :
    DimAtMostOneSpace X :=
  NoSimpleClosedCurve.dimAtMostOne_of_closed_cover
    DendriteTheory.noSimpleClosedCurve_of_contractible_cds F hc hu hp

end TopologyByExample
