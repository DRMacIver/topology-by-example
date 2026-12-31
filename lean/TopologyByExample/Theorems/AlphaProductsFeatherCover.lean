/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsFeatherImage
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.Paracompactness

/-!
# Groups of pointwise countable type are paracompact

Take a compact set of countable outer character containing one.
The preceding coordinate map gives each image point a neighbourhood
whose preimage lies in any prescribed neighbourhood of the corresponding
translate. Given an open cover, cover that translate by finitely many
members and refine the image neighbourhoods locally finitely.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.Alpha.Feathered

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous map to a pseudometrizable space suffices for paracompactness
if the preimages of sufficiently small neighbourhoods are covered by finite
parts of any given open cover. -/
theorem paracompact_of_target [PseudoMetrizableSpace Y] (f : X → Y) (hf : Continuous f)
    (h : ∀ (I : Type u) (A : I → Set X), (∀ i, IsOpen (A i)) → (⋃ i, A i) = univ →
      ∀ x, ∃ V ∈ 𝓝 (f x), ∃ S : Finset I, f ⁻¹' V ⊆ ⋃ i ∈ S, A i) :
    ParacompactSpace X := by
  classical
  constructor
  intro I A ho hc
  choose V hv S hs using h I A ho hc
  let W (x : X) := (Subtype.val : range f → Y) ⁻¹' interior (V x)
  have hW (x) : IsOpen (W x) := isOpen_interior.preimage continuous_subtypeVal
  have hcov : (⋃ x, W x) = univ := by
    apply eq_univ_of_forall
    rintro ⟨_, x, rfl⟩
    exact mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hv x)⟩
  have : ParacompactSpace (range f) := paracompactSpace_of_pseudoMetrizableSpace
  obtain ⟨B, hb, hb', hl, hsub⟩ := precise_refinement W hW hcov
  let C (x : X) := rangeFactorization f ⁻¹' B x
  have hC : LocallyFinite C := hl.preimage_continuous hf.rangeFactorization
  let P := Σ x : X, (S x : Set I)
  let R (p : P) := C p.1 ∩ A p.2.val
  refine ⟨P, R, fun p ↦ ((hb _).preimage hf.rangeFactorization).inter (ho _),
    eq_univ_of_forall fun y ↦ ?_, fun y ↦ ?_, fun p ↦ ⟨p.2.val, inter_subset_right⟩⟩
  · obtain ⟨x, hx⟩ := mem_iUnion.mp
      (show rangeFactorization f y ∈ ⋃ x, B x by rw [hb']; exact mem_univ _)
    have hy : f y ∈ V x := interior_subset (hsub x hx)
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hs x hy)
    exact mem_iUnion.mpr ⟨⟨x, i, hi⟩, hx, hyi⟩
  obtain ⟨T, ht, hfin⟩ := hC y
  refine ⟨T, ht, (hfin.sigma fun x _ ↦ toFinite (univ : Set (S x : Set I))).subset ?_⟩
  rintro ⟨x, i⟩ ⟨z, ⟨hz, -⟩, hzt⟩
  exact ⟨⟨z, hz, hzt⟩, mem_univ _⟩

/-- In a topological group a single compact set of countable outer character
through the identity gives a locally finite refinement of every open cover. -/
theorem group_paracompact [Group X] [IsTopologicalGroup X] (h : PointwiseCountableType X) :
    ParacompactSpace X := by
  obtain ⟨K, hk, hc, hb⟩ := h 1
  obtain ⟨U, hu⟩ := (𝓝ˢ K).exists_antitone_basis
  have hU (n) : U n ∈ 𝓝 (1 : X) := mem_nhdsSet_iff_forall.mp (hu.mem n) _ hk
  obtain ⟨f, hf, hsmall⟩ := coordinates_map U hU
  have := coordinates X
  refine paracompact_of_target f hf fun I A ho hcov x ↦ ?_
  obtain ⟨S, hs⟩ := (hc.image (continuous_mul_const x)).elim_finite_subcover A ho
    (by rw [hcov]; exact subset_univ _)
  let W := ⋃ i ∈ S, A i
  have hw : IsOpen W := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i
  have hn : (· * x) ⁻¹' W ∈ 𝓝ˢ K :=
    (hw.preimage (continuous_mul_const x)).mem_nhdsSet.mpr (image_subset_iff.mp hs)
  obtain ⟨n, hn'⟩ := hu.mem_iff.mp hn
  obtain ⟨V, hv, hV⟩ := hsmall x n
  refine ⟨V, hv, S, fun y hy ↦ ?_⟩
  have he : y * x⁻¹ * x ∈ W := hn' (hV y hy)
  rwa [inv_mul_cancel_right] at he

/-- The underlying-space formulation. -/
theorem paracompact [AdmitsTopologicalGroupStructure X] (h : PointwiseCountableType X) :
    ParacompactSpace X := by
  obtain ⟨g, _⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  exact group_paracompact h

end TopologyByExample.Alpha.Feathered
