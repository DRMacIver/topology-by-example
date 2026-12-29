/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenClosedPoints
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.ProjectiveDimension
import TopologyByExample.Theorems.CozeroCompactBounds
import TopologyByExample.Theorems.CoreCompactCozero
import Mathlib.Tactic.TypeStar

/-!
# Closed points with least clopen neighbourhoods

In a T₀ pseudonormal space with weak local compactness or core compactness,
strong zero-dimensionality supplies a compact clopen basis at each closed point.
Open components then give collectionwise Hausdorffness. The argument applies
to F-spaces of countable tightness. For projectively Rothberger F-spaces,
compact clopen neighbourhoods have finite clopen algebras, giving the same
conclusion without a tightness bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- When components are open, every point has a least clopen neighbourhood. -/
theorem LocalHomotopy.OpenComponents.isOpen_iInter_clopen_nhds
    (h : LocalHomotopy.OpenComponents X) (x : X) :
    IsOpen (⋂ V : Set X, ⋂ (_ : IsClopen V ∧ x ∈ V), V) := by
  have ho := LocalHomotopy.components_iff.mp h x
  have hc : IsClopen (connectedComponent x) := ⟨isClosed_connectedComponent, ho⟩
  convert ho using 1
  exact Subset.antisymm (iInter₂_subset _ ⟨hc, mem_connectedComponent⟩)
    (subset_iInter₂ fun _ hv ↦ hv.1.connectedComponent_subset hv.2)

namespace PseudonormalSpace

variable [T0Space X] [PseudonormalSpace X]

/-- Strong zero-dimensionality separates the zero and one fibres of a
bump function around a closed point. -/
theorem compact_clopen_nhds_of_stronglyZeroDimensional [StronglyZeroDimensionalSpace X]
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X)
    {x : X} (hx : IsClosed ({x} : Set X)) {U : Set X} (ho : IsOpen U) (hu : x ∈ U) :
    ∃ H : Set X, IsCompact H ∧ IsClopen H ∧ x ∈ H ∧ H ⊆ U := by
  obtain ⟨K, hn, hc, hk⟩ := compact_closed_nhds_of_closedPoint hl hx
  obtain ⟨f, -, hs, he⟩ := bump_of_compact_closed_nhds hx hc hk hn
    (ho.inter isOpen_interior) ⟨hu, mem_interior_iff_mem_nhds.mpr hn⟩
  have hz (r : ℝ) : ZeroSets.IsZeroSet {y | f y = r} :=
    ⟨fun y ↦ f y - r, f.continuous.sub continuous_const, by ext; simp [sub_eq_zero]⟩
  obtain ⟨H, hh, hxH, h0⟩ := StronglyZeroDimensionalSpace.out _ _ (hz 1) (hz 0)
    (disjoint_left.mpr fun _ h h' ↦ one_ne_zero ((Eq.symm h).trans h'))
  have hsub : H ⊆ U ∩ interior K := fun _ hy ↦ hs fun h ↦ h0 h hy
  exact ⟨H, hc.of_isClosed_subset hh.1 (hsub.trans (inter_subset_right.trans interior_subset)),
    hh, hxH he, hsub.trans inter_subset_left⟩

private theorem clopen_basis [StronglyZeroDimensionalSpace X]
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X)
    (x : X) (hx : IsClosed ({x} : Set X)) (U : Set X) (ho : IsOpen U) (hu : x ∈ U) :
    ∃ H : Set X, IsClopen H ∧ x ∈ H ∧ H ⊆ U := by
  obtain ⟨H, -, hh, ha, hs⟩ := compact_clopen_nhds_of_stronglyZeroDimensional hl hx ho hu
  exact ⟨H, hh, ha, hs⟩

/-- Open components separate all closed discrete spaces when closed points
have clopen bases. -/
theorem collectionwiseHausdorff_of_openComponents [StronglyZeroDimensionalSpace X]
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X)
    (h : LocalHomotopy.OpenComponents X) : CollectionwiseHausdorffSpace X :=
  collectionwiseHausdorff_of_clopen_points (clopen_basis hl) fun x _ ↦
    h.isOpen_iInter_clopen_nhds x

variable [FSpace X]

/-- In countably tight F-spaces either form of local compactness makes
cozero sets closed. -/
theorem collectionwiseHausdorff_of_countablyTight [CountablyTightSpace X]
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X) :
    CollectionwiseHausdorffSpace X := by
  have hc (U : Set X) (hu : IsCozero U) : IsClosed U := by
    rcases hl with h | h
    · exact FSpace.closed_of_kOne (.inr (.inl inferInstance)) hu
    exact FSpace.closed_of_coreCompact_tight hu
  have : StronglyZeroDimensionalSpace X := by
    constructor
    intro A B ha _ hd
    have hco : IsCozero Aᶜ := show ZeroSets.IsZeroSet (Aᶜ)ᶜ by rwa [compl_compl]
    exact ⟨A, ⟨ha.isClosed, isClosed_compl_iff.mp (hc _ hco)⟩, Subset.rfl, hd.subset_compl_left⟩
  exact collectionwiseHausdorff_of_openComponents hl
    (FSpace.openComponents_of_countablyTight_closed_cozero hc)

/-- A compact clopen piece inherits the projective property by retraction.
Its normality converts the F-space condition into separation by zero sets. -/
theorem finite_clopens_of_compact_clopen (h : ProjectivelyRothberger X)
    {H : Set X} (hc : IsCompact H) (ho : IsClopen H) (hn : H.Nonempty) :
    {V : Set H | IsClopen V}.Finite := by
  have : CompactSpace H := isCompact_iff_compactSpace.mp hc
  have : PseudonormalSpace H := of_isClosedEmbedding ho.1.isClosedEmbedding_subtypeVal
  have : NormalSpace H := normal_of_compact_t0
  have := FSpace.of_isClopen ho hn
  have : ZeroSetFSpace H := normal_fSpace_zeroSetF
  have hs : StarCover.StronglyStarCompact H := StarCover.StronglyStarCompact.of_compact
  have := hs.starCompact.pseudocompact
  obtain ⟨r, hr, he⟩ := clopen_retraction ho hn
  have hfc : FunctionallyCountable H :=
    FunctionallyCountable.of_projectivelySigmaCompact_rothberger
      ProjectivelySigmaCompact.of_sigmaCompact (h.image hr he.surjective)
  exact hfc.finite_clopens_of_zeroSetF

/-- Projective Rothbergerness supplies both clopen bases at closed points
and a local finiteness bound on their clopen algebras. -/
theorem collectionwiseHausdorff_of_projectivelyRothberger
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X)
    (h : ProjectivelyRothberger X) : CollectionwiseHausdorffSpace X := by
  have := h.stronglyZeroDimensional
  apply collectionwiseHausdorff_of_clopen_points (clopen_basis hl)
  intro x hx
  obtain ⟨H, hc, ho, ha, -⟩ :=
    compact_clopen_nhds_of_stronglyZeroDimensional hl hx isOpen_univ (mem_univ x)
  exact isOpen_iInter_clopen_nhds_of_finite (finite_clopens_of_compact_clopen h hc ho ⟨x, ha⟩)
    ho ha

end PseudonormalSpace

end TopologyByExample
