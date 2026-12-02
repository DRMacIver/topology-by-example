/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferCorridorDisjoint

/-!
# Joining locally finite fibre envelopes through the strip

Disjoint locally finite insertion-chart envelopes can be moved simultaneously
into a dense open plane. Pulling that plane back gives an actual open plane
containing all their compact fibre heads. Its trace on the closed origin
subspace consists exactly of the chosen envelope traces, and it agrees with the
original plane outside the prescribed supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} {A : Type*} {ι : Type*}
  [TopologicalSpace Y] [T2Space Y] [TopologicalSpace A] [Countable A]
  {X : ι → Type*} [∀ i, TopologicalSpace (X i)]

/-- A disjoint locally finite family of fibre envelopes can be moved into the dense strip
by one homeomorphism. Every origin outside the selected envelopes stays fixed. -/
theorem exists_simultaneous_fibreTube_compression
    (e : ∀ i, X i ≃ₜ Complex.slitPlane) (t : ι → Fibre)
    (j : ∀ i, Attached (e i) → Y) (hj : ∀ i, IsOpenEmbedding (j i))
    {o : A → Y} (ho : IsClosedEmbedding o)
    (V : ι → Set Y) (hV : ∀ i, IsOpen (V i))
    (hhead : ∀ i, (j i ∘ fibre (e i)) '' Iic (t i) ⊆ V i)
    (hloc : LocallyFinite V) (hdis : Pairwise fun i k ↦ Disjoint (V i) (V k))
    {M : Set Y} (hM : IsOpen M) (hdense : Dense M) :
    ∃ ε : ι → ℝ, ∃ H : Y ≃ₜ Y,
      (∀ i, 0 < ε i ∧ j i '' fibreTube (e i) (t i) (ε i) ⊆ V i ∧
        IsClopen (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i))) ∧
        IsCompact (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)))) ∧
      (∀ i, H '' (j i '' fibreTube (e i) (t i) (ε i)) ⊆ M ∩ V i) ∧
      EqOn H id (⋃ i, V i)ᶜ ∧
      (∀ a, (∀ i, o a ∉ j i '' fibreTube (e i) (t i) (ε i)) → H (o a) = o a) ∧
      ∃ K : ι → Set Y, (∀ i, IsCompact (K i) ∧ K i ⊆ V i) ∧
        EqOn H id (⋃ i, K i)ᶜ ∧ (∀ i, H '' V i = V i) := by
  choose ε η h hε hεη hsub htrace hfix hinto horigin using fun i ↦
    exists_origin_preserving_compression (e i) (t i) (hj i) ho (hV i) (hhead i) hM hdense
  let K := fun i ↦ j i '' fibreTube (e i) (t i) (η i)
  have hK : ∀ i, IsClosed (K i) := fun i ↦
    ((isCompact_fibreTube (e i) (t i) (η i)).image (hj i).continuous).isClosed
  have hlocal : LocallyFinite K := hloc.subset hsub
  let H := disjointMotion hV hK hsub hlocal hdis h hfix
  have hsmall : ∀ i, j i '' fibreTube (e i) (t i) (ε i) ⊆ K i := by
    intro i
    exact image_mono (fibreTube_mono (e i) (t i) (hεη i).le)
  have htraces : ∀ i, IsClopen (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i))) ∧
      IsCompact (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i))) := by
    intro i
    have hcompact := (isCompact_fibreTube (e i) (t i) (ε i)).image (hj i).continuous
    have hinterior : j i '' fibreTube (e i) (t i) (ε i) ⊆ interior (K i) :=
      (image_mono (fibreTube_subset_interior (e i) (t i) (hεη i))).trans
        ((hj i).isOpenMap.image_interior_subset _)
    have heq : o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)) = o ⁻¹' interior (K i) := by
      apply Subset.antisymm (preimage_mono hinterior)
      intro a ha
      have haK : o a ∈ K i := (interior_subset : interior (K i) ⊆ K i) ha
      exact (htrace i).symm ▸ (show a ∈ o ⁻¹' K i from haK)
    refine ⟨⟨hcompact.isClosed.preimage ho.continuous, ?_⟩,
      ho.isCompact_preimage hcompact⟩
    rw [heq]
    exact isOpen_interior.preimage ho.continuous
  refine ⟨ε, H, fun i ↦ ⟨hε i, (hsmall i).trans (hsub i), htraces i⟩,
    ?_, ?_, ?_, K, ?_, ?_, ?_⟩
  · intro i
    rintro _ ⟨y, hy, rfl⟩
    change disjointMotion hV hK hsub hlocal hdis h hfix y ∈ M ∩ V i
    rw [disjointMotion_apply_mem hV hK hsub hlocal hdis h hfix (hsub i (hsmall i hy))]
    refine ⟨hinto i (mem_image_of_mem (h i) hy), ?_⟩
    have hfixV : EqOn (h i) id (V i)ᶜ :=
      fun x hx ↦ hfix i (fun hxK ↦ hx (hsub i hxK))
    have hpres := BrownMonotone.image_eq_self_of_eqOn_compl (h i) hfixV
    exact hpres ▸ mem_image_of_mem (h i) (hsub i (hsmall i hy))
  · intro y hy
    apply disjointMotion_eq_of_notMem hV hK hsub hlocal hdis h hfix
    exact fun i hi ↦ hy (mem_iUnion.mpr ⟨i, hsub i hi⟩)
  · intro a ha
    apply disjointMotion_eq_of_notMem hV hK hsub hlocal hdis h hfix
    intro i hai
    exact ha i (show a ∈ o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)) from
      (htrace i).symm ▸ hai)
  · exact fun i ↦ ⟨(isCompact_fibreTube (e i) (t i) (η i)).image (hj i).continuous,
      hsub i⟩
  · intro y hy
    exact disjointMotion_eq_of_notMem hV hK hsub hlocal hdis h hfix
      (fun i hi ↦ hy (mem_iUnion.mpr ⟨i, hi⟩))
  · intro i
    have hfixV : EqOn (h i) id (V i)ᶜ :=
      fun x hx ↦ hfix i (fun hxK ↦ hx (hsub i hxK))
    have hpres := BrownMonotone.image_eq_self_of_eqOn_compl (h i) hfixV
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      change disjointMotion hV hK hsub hlocal hdis h hfix x ∈ V i
      rw [disjointMotion_apply_mem hV hK hsub hlocal hdis h hfix hx]
      exact hpres ▸ mem_image_of_mem (h i) hx
    · intro hy
      obtain ⟨x, hx, hxy⟩ := (show y ∈ h i '' V i from hpres.symm ▸ hy)
      refine ⟨x, hx, ?_⟩
      exact (disjointMotion_apply_mem hV hK hsub hlocal hdis h hfix hx).trans hxy

/-- Pulling back a plane by an ambient homeomorphism gives an explicit plane chart. -/
def pullbackPlaneCoordinate (H : Y ≃ₜ Y) {M : Set Y} (eM : M ≃ₜ (ℝ × ℝ)) :
    (H ⁻¹' M) ≃ₜ (ℝ × ℝ) :=
  (H.isEmbedding.homeomorphOfSubsetRange (fun y _ ↦ H.surjective y)).trans eM

omit [T2Space Y] in
/-- Every compact subset of an open plane lies in the interior of a compact coordinate
ball. In particular, finitely many joined fibre envelopes admit one tame compact enclosure. -/
theorem exists_coordinate_enclosure {G K : Set Y} (hG : IsOpen G)
    (eG : G ≃ₜ (ℝ × ℝ)) (hK : IsCompact K) (hKG : K ⊆ G) :
    ∃ r : ℝ, 0 < r ∧ K ⊆ interior (BrownMonotone.chartClosedBall eG r) ∧
      IsCompact (BrownMonotone.chartClosedBall eG r) ∧
      BrownMonotone.chartClosedBall eG r ⊆ G := by
  have hcompact : IsCompact ((Subtype.val : G → Y) ⁻¹' K) :=
    IsEmbedding.subtypeVal.isInducing.isCompact_preimage' hK (by simpa using hKG)
  obtain ⟨r, hr, hbound⟩ := (hcompact.image eG.continuous).isBounded.subset_ball_lt 0 0
  let f : ℝ × ℝ → Y := fun p ↦ (eG.symm p : Y)
  have hf : IsOpenEmbedding f := BrownMonotone.isOpenEmbedding_chart hG eG
  refine ⟨r, hr, ?_, BrownMonotone.isCompact_chartClosedBall eG r,
    BrownMonotone.chartClosedBall_subset eG r⟩
  intro y hy
  have hymem : y ∈ f '' Metric.ball 0 r := by
    refine ⟨eG ⟨y, hKG hy⟩, hbound ⟨⟨y, hKG hy⟩, hy, rfl⟩, ?_⟩
    simp [f]
  have hsub : f '' Metric.ball 0 r ⊆ BrownMonotone.chartClosedBall eG r :=
    image_mono Metric.ball_subset_closedBall
  exact interior_mono hsub ((hf.isOpenMap _ Metric.isOpen_ball).interior_eq.symm ▸ hymem)

/-- A dense open plane can be enlarged around a disjoint locally finite family of fibre
heads, with an exact origin trace and with all changes confined to their specified supports.
The resulting plane and its ambient placement are constructed by supported homeomorphisms. -/
theorem exists_joined_fibre_plane
    (e : ∀ i, X i ≃ₜ Complex.slitPlane) (t : ι → Fibre)
    (j : ∀ i, Attached (e i) → Y) (hj : ∀ i, IsOpenEmbedding (j i))
    {o : A → Y} (ho : IsClosedEmbedding o)
    (V : ι → Set Y) (hV : ∀ i, IsOpen (V i))
    (hhead : ∀ i, (j i ∘ fibre (e i)) '' Iic (t i) ⊆ V i)
    (hloc : LocallyFinite V) (hdis : Pairwise fun i k ↦ Disjoint (V i) (V k))
    {M : Set Y} (hM : IsOpen M) (hdense : Dense M) (eM : M ≃ₜ (ℝ × ℝ))
    (horigins : ∀ a, o a ∉ M) :
    ∃ ε : ι → ℝ, ∃ H : Y ≃ₜ Y,
      (∀ i, 0 < ε i ∧ j i '' fibreTube (e i) (t i) (ε i) ⊆ V i ∧
        IsClopen (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i))) ∧
        IsCompact (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)))) ∧
      IsOpen (H ⁻¹' M) ∧ Nonempty ((H ⁻¹' M) ≃ₜ (ℝ × ℝ)) ∧
      (∀ i, (j i ∘ fibre (e i)) '' Iic (t i) ⊆ H ⁻¹' M) ∧
      o ⁻¹' (H ⁻¹' M) = ⋃ i, o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)) ∧
      EqOn H id (⋃ i, V i)ᶜ ∧
      (∀ y, y ∉ ⋃ i, V i → (y ∈ H ⁻¹' M ↔ y ∈ M)) := by
  obtain ⟨ε, H, hε, hinto, hfix, hfixed_origins, _⟩ :=
    exists_simultaneous_fibreTube_compression e t j hj ho V hV hhead hloc hdis hM hdense
  refine ⟨ε, H, hε, hM.preimage H.continuous, ⟨pullbackPlaneCoordinate H eM⟩, ?_,
    ?_, hfix, ?_⟩
  · intro i y hy
    exact (hinto i (mem_image_of_mem H (interior_subset
      ((transported_fibreTube (e i) (t i) (hj i) (hε i).1).2 hy)))).1
  · ext a
    constructor
    · intro ha
      by_contra hnot
      have hmissing : ∀ i, o a ∉ j i '' fibreTube (e i) (t i) (ε i) :=
        fun i hi ↦ hnot (mem_iUnion.mpr ⟨i, hi⟩)
      exact horigins a (by simpa only [mem_preimage, hfixed_origins a hmissing] using ha)
    · intro ha
      obtain ⟨i, hi⟩ := mem_iUnion.mp ha
      exact (hinto i (mem_image_of_mem H hi)).1
  · intro y hy
    change H y ∈ M ↔ y ∈ M
    rw [hfix hy]
    rfl

end TopologyByExample.PrueferAttachment
