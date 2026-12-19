/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorTreeBiconnected
public import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.EmbeddingHeredity
import Mathlib.Tactic.TypeStar

/-!
# Separable subspaces of the Cantor tree amalgam

A light map into a regular T₁ punctiform space detects total disconnectedness on
sets whose images lie in a σ-compact subspace. A Lindelöf subcover gives such a
bound even when an exceptional set must be treated separately. For the Cantor
tree construction this set is the common core of the pieces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample

/-- A light map into a regular T₁ punctiform space detects total disconnectedness
when the image is bounded by σ-compact sets locally and the complement of the
exceptional set in the given subspace is Lindelöf. -/
theorem isTotallyDisconnected_of_light_of_isLindelof_sdiff
    {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [RegularSpace Y] [T1Space Y] [PunctiformSpace Y]
    {f : X → Y} (hf : Continuous f) (ht : ∀ y, IsTotallyDisconnected (f ⁻¹' {y}))
    {E : Set X} {H : Set Y} (hH : IsSigmaCompact H) (he : MapsTo f E H)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hu : Eᶜ ⊆ ⋃ i, U i)
    (K : ι → Set Y) (hk : ∀ i, IsSigmaCompact (K i))
    (hi : ∀ i, MapsTo f (U i) (H ∪ K i))
    {A : Set X} (ha : IsLindelof (A \ E)) : IsTotallyDisconnected A := by
  obtain ⟨J, hJ, hsub⟩ := ha.elim_countable_subcover U ho ((sdiff_subset_compl A E).trans hu)
  let S := H ∪ ⋃ i ∈ J, K i
  have hs : IsSigmaCompact S := by
    unfold S
    rw [union_eq_iUnion]
    apply isSigmaCompact_iUnion
    intro b
    cases b
    · exact isSigmaCompact_biUnion hJ fun i _ ↦ hk i
    · exact hH
  have him : MapsTo f A S := by
    intro x hx
    by_cases hxe : x ∈ E
    · exact Or.inl (he hxe)
    obtain ⟨i, hij, hxi⟩ := mem_iUnion₂.mp (hsub ⟨hx, hxe⟩)
    exact (hi i hxi).imp_right fun h ↦ mem_iUnion₂.mpr ⟨i, hij, h⟩
  let : SigmaCompactSpace S := isSigmaCompact_iff_sigmaCompactSpace.mp hs
  let : PunctiformSpace S := punctiformSpace_of_injective Subtype.val_injective
    continuous_subtypeVal
  let : ZeroDimensionalSpace S := PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional
  have htd : IsTotallyDisconnected S := totallyDisconnectedSpace_subtype_iff.mp inferInstance
  intro B hb hbc
  by_contra hn
  exact not_subsingleton_image_of_totallyDisconnected_fibers ht hbc hn
    (htd _ (him.mono_left hb).image_subset (hbc.image _ hf.continuousOn))

namespace MetricZFC

open MetricAmalgam Conj5ThinSeed

/-- For every carrier plan, all separable subspaces of the associated complete
amalgam are totally disconnected. -/
theorem Complete.isTotallyDisconnected_of_isSeparable (p : Plan)
    {A : Set (Complete.Space p)} (hA : IsSeparable A) : IsTotallyDisconnected A := by
  let : BiconnectedSpace p.points := p.biconnectedSpace
  let : PunctiformSpace p.points := PolishSpaces.biconnected_t2_punctiform
  let : PunctiformSpace (Complete.Carrier p) :=
    punctiformSpace_of_injective BoundedMetric.homeomorph.injective
      BoundedMetric.homeomorph.continuous
  let e := Complete.port p
  let he := Complete.isometry_port p
  let g := fun i : Complete.Copies p ↦ Conj5CompletePieces.map i.1 p.sub
  let c := Complete.coreMap p
  have hg : ∀ i, LipschitzWith 1 (g i) := fun i ↦ Conj5CompletePieces.lipschitz_map i.1 p.sub
  have hc : ∀ i k, g i (e i k) = c k := fun i ↦ Conj5CompletePieces.map_port i.1 p.sub
  have hcore : ∀ i x k, g i x = c k → x = e i k :=
    fun i ↦ Conj5CompletePieces.eq_port_of_map_eq i.1 p.sub
  let E := range (MetricAmalgam.core e he)
  let U (i : Complete.Copies p) := range (ofPiece e he i) \ E
  let K (i : Complete.Copies p) := range (fun x : i.1.piece.points ↦
    (⟨⟨x.val, i.1.subset x.property⟩⟩ : Complete.Carrier p))
  have hK (i : Complete.Copies p) : IsCompact (K i) :=
    isCompact_range (BoundedMetric.homeomorph.symm.continuous.comp
      (continuous_subtypeVal.subtype_mk _))
  have hH : IsSigmaCompact (range c) := by
    let : Countable p.D.points := p.D.countable.to_subtype
    let : Countable (Complete.Core p) := DiscreteCore.equiv.injective.countable
    rw [range_eq_iUnion]
    exact isSigmaCompact_iUnion_of_isCompact _ (fun _ ↦ isCompact_singleton)
  refine isTotallyDisconnected_of_light_of_isLindelof_sdiff
    (MetricAmalgam.lipschitz_map e he g c hg hc).continuous
    (@MetricAmalgam.isTotallyDisconnected_fiber _ _ _ _ _ _ _ _ e he g c hg hc _ _ _
      (fun i ↦ Conj5CompletePieces.totallyDisconnectedSpace i.1) hcore)
    (E := E) hH ?_ U (isOpen_bulk e he) ?_ K (fun i ↦ (hK i).isSigmaCompact) ?_ ?_
  · rintro _ ⟨k, rfl⟩
    exact ⟨k, (map_core e he g c hg hc k).symm⟩
  · intro x hx
    obtain ⟨i, y, rfl⟩ := exists_piece e he x
    exact mem_iUnion.mpr ⟨i, mem_range_self y, hx⟩
  · rintro i _ ⟨⟨⟨x | k⟩, rfl⟩, -⟩
    · exact Or.inr ⟨i.1.homeomorph (actualStripData.projection
        (Conj5CompletePieces.normalizedHomeomorph i.1 x)), rfl⟩
    · exact Or.inl ⟨⟨k.val.val⟩, rfl⟩
  · let : SecondCountableTopology (A \ E : Set (Complete.Space p)) :=
      (hA.mono sdiff_subset).secondCountableTopology
    exact IsLindelof.of_coe

/-- Every separable subspace of the ZFC Cantor tree metric amalgam is totally disconnected. -/
theorem isTotallyDisconnected_of_isSeparable {A : Set Amalgam} (hA : IsSeparable A) :
    IsTotallyDisconnected A :=
  Complete.isTotallyDisconnected_of_isSeparable plan hA

end MetricZFC
end TopologyByExample
