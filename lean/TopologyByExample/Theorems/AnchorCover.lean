/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Anchor
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.DisjointOnCountable
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Countable covers of the extension indexed by countable sets

In every countable open cover one member covers every added point. Retaining
this member suffices to extend a point-finite refinement of the original cover.
For a second countable normal space, this member misses only countably many
points. Disjoint open sets refining a finite cover then suffice on its complement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Anchor

variable {X : Type} [TopologicalSpace X] (o : X)

/-- One member covers all added points by taking the union of any countable
list of missed indices. -/
theorem covers_tips {ι : Type} [Countable ι] (U : ι → Set (Space o))
    (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ i, ∀ D, tip o D ∈ U i := by
  by_contra! hn
  choose E hE using hn
  let D : Index X := ⟨⋃ i, (E i).val, countable_iUnion fun i ↦ (E i).property⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show tip o D ∈ ⋃ i, U i by rw [hc]; trivial)
  have hsub : (E i).val ⊆ D.val := subset_iUnion (fun j ↦ (E j).val) i
  exact hE i ((((isOpen_iff o).mp (ho i)).2 D hi).2.2 (E i) hsub)

/-- A dense countable subset of the complement tests its countability. -/
theorem countable_complement [SecondCountableTopology X] {U : Set (Space o)}
    (ho : IsOpen U) (ht : ∀ D, tip o D ∈ U) : (old o ⁻¹' U)ᶜ.Countable := by
  obtain ⟨D, hD, hsub, hd⟩ := exists_countable_dense_subset (old o ⁻¹' U)ᶜ
  have hc := (((isOpen_iff o).mp ho).2 ⟨D, hD⟩ (ht _)).2.1
  have he : D \ (old o ⁻¹' U) = D :=
    Subset.antisymm sdiff_subset (fun _ hx ↦ ⟨hx, hsub hx⟩)
  change (closure (D \ (old o ⁻¹' U))).Countable at hc
  rw [he] at hc
  exact hc.mono hd

/-- Retaining a single cover member in addition to a disjoint refinement
gives covering dimension at most one. -/
theorem dimension_le_one [SecondCountableTopology X] [NormalSpace X] :
    DimAtMostOneSpace (Space o) := by
  refine ⟨fun m U ho hc ↦ ?_⟩
  obtain ⟨k, hk⟩ := covers_tips o U ho hc
  let T (i : Fin m) := old o ⁻¹' U i
  have hto (i) : IsOpen (T i) := (ho i).preimage (old_embedding o).continuous
  have htc : (⋃ i, T i) = univ := by
    unfold T
    rw [← preimage_iUnion, hc, preimage_univ]
  have hf : (T k)ᶜ.Countable := countable_complement o (ho k) hk
  obtain ⟨W, hwo, hsub, hwc, hdis⟩ := CountableTip.disjoint_on_countable T hto htc _ hf
  let V (i : Fin m) := if i = k then U i else old o '' W i
  have hW (i) : old o '' W i ⊆ U i := image_subset_iff.mpr (hsub i)
  have keep : V k = U k := ite_eq_left rfl
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall ?_, fun p ↦ ?_⟩
  · unfold V
    split
    · exact ho i
    · exact (old_embedding o).isOpenMap _ (hwo i)
  · unfold V
    split
    · exact subset_rfl
    · exact hW i
  · rintro (x | D)
    · by_cases hx : old o x ∈ U k
      · exact mem_iUnion.mpr ⟨k, keep.symm ▸ hx⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hwc (show x ∈ (T k)ᶜ from hx))
      refine mem_iUnion.mpr ⟨i, ?_⟩
      unfold V
      split
      · exact hsub i hi
      · exact mem_image_of_mem _ hi
    · exact mem_iUnion.mpr ⟨k, keep.symm ▸ hk D⟩
  let A := {i | p ∈ old o '' W i}
  have ha : A.Subsingleton := by
    rintro i ⟨x, hx, rfl⟩ j ⟨y, hy, he⟩
    obtain rfl := (old_embedding o).injective he
    by_contra hij
    exact disjoint_left.mp (hdis hij) hx hy
  have hle : {i | p ∈ V i} ⊆ insert k A := by
    intro i hi
    by_cases h : i = k
    · exact Or.inl h
    change p ∈ V i at hi
    rw [show V i = old o '' W i from ite_eq_right h] at hi
    exact Or.inr hi
  exact (ncard_le_ncard hle).trans ((ncard_insert_le k A).trans
    (Nat.add_le_add_right (ncard_le_one_iff_subsingleton.mpr ha) 1))

/-- The extension of a second countable metrizable space is finite-dimensional. -/
theorem dimension [SecondCountableTopology X] [MetrizableSpace X] :
    FiniteDimensionalSpace (Space o) := by
  let _ := metrizableSpaceMetric X
  exact ⟨1, (dimension_le_one o).out⟩

/-- A point-finite refinement of the trace of a countable cover needs only
one extra member in the extension. -/
theorem countablyMetacompact [MetrizableSpace X] : CountablyMetacompactSpace (Space o) := by
  let _ := metrizableSpaceMetric X
  refine ⟨fun U hu ho hc ↦ ?_⟩
  have := hu.to_subtype
  have hc' : (⋃ u : U, (u : Set (Space o))) = univ := by rw [← sUnion_eq_iUnion, hc]
  obtain ⟨k, hk⟩ := covers_tips o (fun u : U ↦ u.val) (fun u ↦ ho _ u.property) hc'
  let T := (fun u ↦ old o ⁻¹' u) '' U
  have hto : ∀ t ∈ T, IsOpen t := by
    rintro _ ⟨u, hu, rfl⟩
    exact (ho _ hu).preimage (old_embedding o).continuous
  have htc : ⋃₀ T = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (show old o x ∈ ⋃₀ U by rw [hc]; trivial)
    exact mem_sUnion.mpr ⟨_, ⟨u, hu, rfl⟩, hx⟩
  obtain ⟨V, hVo, hVc, hVf, hVr⟩ := MetacompactSpace.pointFinite_refinement T hto htc
  let e (v : V) := old o '' v.val
  refine ⟨insert k.val (range e), ?_, ?_, ?_, ?_⟩
  · rintro _ (rfl | ⟨v, rfl⟩)
    · exact ho _ k.property
    · exact (old_embedding o).isOpenMap _ (hVo _ v.property)
  · refine eq_univ_of_forall ?_
    rintro (x | D)
    · obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ V by rw [hVc]; trivial)
      exact mem_sUnion.mpr ⟨_, Or.inr ⟨⟨v, hv⟩, rfl⟩, mem_image_of_mem _ hx⟩
    · exact mem_sUnion.mpr ⟨k.val, Or.inl rfl, hk D⟩
  · intro z
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (((hVf (down o z)).image e).insert k.val).subset
    rintro _ ⟨⟨w, hw⟩, hz, rfl⟩
    rcases hw with rfl | ⟨v, rfl⟩
    · exact Or.inl rfl
    obtain ⟨x, hx, rfl⟩ := hz
    exact Or.inr ⟨v, by rw [down_old]; exact hx, rfl⟩
  · rintro _ (rfl | ⟨v, rfl⟩)
    · exact ⟨k.val, k.property, subset_rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := hVr _ v.property
    exact ⟨u, hu, image_subset_iff.mpr hs⟩

end TopologyByExample.Anchor
