/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.LeafBundle020
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PseudoArcNotPseudoContractible
public import TopologyByExample.Spaces.ScottArensBernsteinSpace
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Deletions from the pseudo-arc square

The square of a pseudo-arc has no nonconstant paths, but its horizontal and vertical
copies of the pseudo-arc are connected. Delete part of one horizontal line, leaving
either a single point on it or all but a single point. The resulting spaces are
connected and have no countable dispersion set. Both are completely metrizable and
σ-compact, while only the punctured square is locally compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PseudoArcSquares

open PseudoArcConstruction (Space)

/-- The point at the origin in the plane pseudo-arc. -/
def a : Space := ⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩

/-- All horizontal lines except the one at height `a`, where we retain the labels in `A`. -/
def carrier (A : Set Space) : Set (Space × Space) := {p | p.1 ∈ A ∨ p.2 ≠ a}

private theorem not_open_a : ¬ IsOpen ({a} : Set Space) := by
  intro h
  obtain ⟨b, hb⟩ := exists_ne a
  have hu := IsClopen.eq_univ (show IsClopen ({a} : Set Space) from
    ⟨isClosed_singleton, h⟩) (singleton_nonempty a)
  exact hb (show b ∈ ({a} : Set Space) from hu.symm ▸ mem_univ b)

private theorem dense_carrier (A : Set Space) : Dense (carrier A) := by
  have ha := dense_compl_singleton_iff_not_open.mpr not_open_a
  have h : Dense ((univ : Set Space) ×ˢ ({a}ᶜ : Set Space)) := dense_univ.prod ha
  apply Dense.mono _ h
  exact fun _ hz ↦ Or.inr hz.2

private theorem connected (A : Set Space) (ha : A.Nonempty) : PreconnectedSpace (carrier A) := by
  obtain ⟨x, hx⟩ := ha
  obtain ⟨b, hb⟩ := exists_ne a
  let V (u : Space) := range (fun y : Space ↦ (u, y))
  let H (v : Space) := range (fun y : Space ↦ (y, v))
  have hv u : IsPreconnected (V u) := isPreconnected_range (continuous_const.prodMk continuous_id)
  have hh v : IsPreconnected (H v) := isPreconnected_range (continuous_id.prodMk continuous_const)
  have hV (u : Space) (hu : u ∈ A) : V u ⊆ carrier A := by
    rintro _ ⟨y, rfl⟩
    exact Or.inl hu
  have hH (v : Space) (hv : v ≠ a) : H v ⊆ carrier A := by
    rintro _ ⟨y, rfl⟩
    exact Or.inr hv
  apply isPreconnected_iff_preconnectedSpace.mp
  apply isPreconnected_of_forall (x, b)
  rintro ⟨u, v⟩ (hu | hw)
  · exact ⟨V u ∪ H b, union_subset (hV u hu) (hH b hb),
      Or.inr ⟨x, rfl⟩, Or.inl ⟨v, rfl⟩,
      (hv u).union (u, b) ⟨b, rfl⟩ ⟨u, rfl⟩ (hh b)⟩
  · exact ⟨V x ∪ H v, union_subset (hV x hx) (hH v hw),
      Or.inl ⟨b, rfl⟩, Or.inr ⟨u, rfl⟩,
      (hv x).union (x, v) ⟨v, rfl⟩ ⟨x, rfl⟩ (hh v)⟩

private theorem pathless (A : Set Space) : TotallyPathDisconnectedSpace (carrier A) := by
  have : TotallyPathDisconnectedSpace Space := PseudoArcConstruction.totallyPathDisconnectedSpace
  exact TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal

private theorem no_dispersion (A : Set Space) : ¬ HasCountableDispersionSet (carrier A) := by
  rintro ⟨D, hD, hd⟩
  obtain ⟨b, hb⟩ := exists_ne a
  let ht (z : carrier A) := z.val.2
  obtain ⟨y, hy⟩ : ∃ y, y ∉ insert a (ht '' D) := by
    by_contra! hall
    have hc : (univ : Set Space).Countable := ((hD.image ht).insert a).mono fun y _ ↦ hall y
    exact hb (hc.isTotallyDisconnected univ subset_rfl isPreconnected_univ
      (mem_univ b) (mem_univ a))
  let f (x : Space) : carrier A := ⟨(x, y), Or.inr fun e ↦ hy (Or.inl e)⟩
  have hf : Continuous f := (continuous_id.prodMk continuous_const).subtype_mk _
  have hsub : range f ⊆ Dᶜ := by
    rintro _ ⟨x, rfl⟩ hx
    exact hy (Or.inr ⟨f x, hx, rfl⟩)
  have he := hd _ hsub (isPreconnected_range hf) (mem_range_self b) (mem_range_self a)
  exact hb (congrArg (fun p : carrier A ↦ p.val.1) he)

/-- The square with just the point at the origin deleted. -/
abbrev Punctured := ↥(carrier {a}ᶜ)

/-- The square with the horizontal line at the origin deleted except for the origin. -/
abbrev Slit := ↥(carrier {a})

namespace Punctured

private theorem open_carrier : IsOpen (carrier {a}ᶜ) :=
  (isOpen_compl_singleton.preimage continuous_fst).union
    (isOpen_compl_singleton.preimage continuous_snd)

/-- A vertical line and a horizontal line connect each point to a common point. -/
theorem preconnectedSpace : PreconnectedSpace Punctured :=
  connected _ (exists_ne a)

/-- The punctured square inherits total path disconnectedness. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Punctured := pathless _

/-- Every countable deletion leaves a complete horizontal line. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Punctured := no_dispersion _

/-- The punctured square is open in the compact square. -/
theorem locallyCompactSpace : LocallyCompactSpace Punctured :=
  open_carrier.locallyCompactSpace

/-- The punctured square is a proper dense subspace of a Hausdorff space. -/
theorem not_compactSpace : ¬ CompactSpace Punctured := by
  intro h
  have hc : IsCompact (carrier {a}ᶜ) := isCompact_iff_compactSpace.mpr h
  have he := hc.isClosed.closure_eq.symm.trans (dense_carrier _).closure_eq
  have hx : (a, a) ∈ carrier {a}ᶜ := he.symm ▸ mem_univ _
  exact hx.elim (fun h ↦ h rfl) (fun h ↦ h rfl)

end Punctured

namespace Slit

private def layers : Set (Space × Space) := {p | p.2 ≠ a}

private theorem open_layers : IsOpen layers :=
  isOpen_compl_singleton.preimage continuous_snd

private theorem split : carrier {a} = Prod.fst ⁻¹' {a} ∪ layers := rfl

/-- A vertical line and a horizontal line connect each point to a common point. -/
theorem preconnectedSpace : PreconnectedSpace Slit :=
  connected _ (singleton_nonempty a)

/-- The slit square inherits total path disconnectedness. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Slit := pathless _

/-- Every countable deletion leaves a complete horizontal line. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Slit := no_dispersion _

/-- A union of an open set with a closed set in a metric space is a Gδ. -/
theorem completelyMetrizable : IsCompletelyMetrizableSpace Slit := by
  apply IsGδ.isCompletelyMetrizableSpace
  rw [split]
  exact (isClosed_singleton.preimage continuous_fst).isGδ.union open_layers.isGδ

/-- The open part of the slit square is σ-compact and the vertical line is compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace Slit := by
  have := open_layers.locallyCompactSpace
  obtain ⟨K, hk, he⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr
    (inferInstance : SigmaCompactSpace layers)
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  refine ⟨fun n ↦ Prod.fst ⁻¹' {a} ∪ K n,
    fun n ↦ (isClosed_singleton.preimage continuous_fst).isCompact.union (hk n), ?_⟩
  rw [← union_iUnion, he, split]

/-- A compact neighbourhood of the origin would force the horizontal trace there
to contain an open neighbourhood of the origin in the pseudo-arc. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Slit := by
  intro h
  let o : Slit := ⟨(a, a), Or.inl rfl⟩
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds o
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  have hclosed := (hk.image continuous_subtypeVal).isClosed
  have hs : V ∩ carrier {a} ⊆ Subtype.val '' K := fun z hz ↦ ⟨⟨z, hz.2⟩, hu hz.1, rfl⟩
  have hsub := ((dense_carrier _).open_subset_closure_inter hv).trans (closure_minimal hs hclosed)
  let j (x : Space) := (x, a)
  have he : j ⁻¹' V = {a} := by
    ext x
    constructor
    · intro h
      obtain ⟨p, _, hp⟩ := hsub h
      have hm : j x ∈ carrier {a} := hp ▸ p.property
      exact hm.resolve_right fun h ↦ h rfl
    · rintro rfl
      exact hx
  exact not_open_a (he ▸ hv.preimage (show Continuous j from continuous_id.prodMk continuous_const))

end Slit
end TopologyByExample.PseudoArcSquares
