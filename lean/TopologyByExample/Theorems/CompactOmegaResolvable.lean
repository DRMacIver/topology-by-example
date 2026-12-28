/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.OmegaResolvableLocal
public import TopologyByExample.Theorems.ScatteredDyadic
public import TopologyByExample.Theorems.ScatteredImages
public import TopologyByExample.Operators.OmegaResolvableProducts
import Mathlib.Tactic.TypeStar

/-!
# Countably many disjoint dense sets in a crowded locally compact Hausdorff space

Minimal closed sets covering a continuous image lift sequences of disjoint dense sets.
Apply this to a compact neighbourhood mapped onto the Hilbert cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function TopologicalSpace

namespace TopologyByExample.OmegaResolvableSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous surjection from a compact space onto an ω-resolvable Hausdorff space
has a closed ω-resolvable subspace which still maps onto the target. -/
theorem closed_preimage [CompactSpace X] [T2Space Y] {f : X → Y}
    (hf : Continuous f) (hs : Surjective f) (hr : OmegaResolvableSpace Y) :
    ∃ K : Set X, IsClosed K ∧ univ ⊆ f '' K ∧ OmegaResolvableSpace K := by
  obtain ⟨K, hk⟩ := exists_minimal_closed_covering (f := f)
    (fun _ ↦ isClosed_singleton.preimage hf) (s := univ) hs.range_eq.symm.subset
  obtain ⟨D, hd, hp⟩ := hr
  refine ⟨K, hk.prop.1, hk.prop.2, fun n ↦ (f ∘ Subtype.val) ⁻¹' D n, fun n ↦ ?_,
    fun i j hij ↦ (hp hij).preimage _⟩
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨x, hx⟩ := hn
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  have hmiss : ¬ univ ⊆ f '' (K \ V) :=
    fun h ↦ (hk.2 ⟨hk.prop.1.sdiff hv, h⟩ sdiff_subset x.property).2 hx
  obtain ⟨y, -, hy⟩ := not_subset.mp hmiss
  have ho := (((hk.prop.1.sdiff hv).isCompact.image hf).isClosed.isOpen_compl)
  obtain ⟨z, hz, hzd⟩ := (hd n).inter_open_nonempty _ ho ⟨y, hy⟩
  obtain ⟨w, hw, rfl⟩ := hk.prop.2 (mem_univ z)
  exact ⟨⟨w, hw⟩, by_contra fun h ↦ hz ⟨w, ⟨hw, h⟩, rfl⟩, hzd⟩

/-- Every crowded locally compact Hausdorff space is ω-resolvable. -/
theorem of_locallyCompact [LocallyCompactSpace X] [T2Space X] (h : ¬ HasIsolatedPoint X) :
    OmegaResolvableSpace X := by
  apply iff_subspaces.mpr
  rintro U ho ⟨x, hx⟩
  obtain ⟨K, hk, hi, hs⟩ := exists_compact_subset ho hx
  have := isCompact_iff_compactSpace.mp hk
  have hn : ¬ ScatteredSpace K := by
    intro _
    have : ScatteredSpace (interior K) :=
      ScatteredSpace.of_injective (Set.inclusion_injective interior_subset)
        (continuous_inclusion interior_subset)
    have he : IsEmpty (interior K) := isEmpty_of_scatteredSpace_of_not_hasIsolatedPoint (by
      rintro ⟨y, hy⟩
      exact h ⟨y.val, by simpa using isOpen_interior.isOpenMap_subtypeVal _ hy⟩)
    exact he.false ⟨x, hi⟩
  obtain ⟨f, hf, hsur⟩ := exists_surjective_hilbertCube_of_not_scattered hn
  obtain ⟨S, _, hm, hr⟩ := closed_preimage hf hsur (countablePower inferInstance)
  have hne := (univ_nonempty.mono hm).of_image
  refine ⟨Subtype.val '' S, image_subset_iff.mpr fun y _ ↦ hs y.property,
    hne.image _, (invariant (IsEmbedding.subtypeVal.homeomorphImage S)).mp hr⟩

end TopologyByExample.OmegaResolvableSpace
