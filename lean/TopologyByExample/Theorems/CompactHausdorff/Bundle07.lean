/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Finite
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Operators.ConsolidatedPart04
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.CompactHausdorff.Bundle06
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.Compactness.Bundle08
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation

/-!
# `TopologyByExample.Theorems.CompactHausdorff.Bundle07`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
section _Consolidated_001

/-!
# Batch 3 Compact Hausdorff operator transfer theorems

This file establishes additional cross-universe operator transfer theorems for the Compact
Hausdorff spaces study:

* **Disjoint sums (`X ⊕ Y`)**: sequentiality and sequential compactness.
* **Closed-point wedges (`ClosedPointWedge X Y`)**: sequentiality and sequential compactness.
* **Uniform-height cones (`UniformCone X`)**: hereditary separability and sequential compactness.
* **Binary products (`X × Y`)**: hereditary separability when one factor is second countable,
  reflection of sequentiality to nonempty factors, and sequentiality when one factor is compact
  Hausdorff and first (in particular, second) countable.
* **One-point compactifications (`OnePoint X`)**: cardinality `≤ 𝔠`, hereditary separability,
  weight `≤ 𝔠` (for weakly locally compact Hausdorff bases), obstructions to first countability
  and perfect normality from non-Lindelöfness, hereditary paracompactness (for weakly locally
  compact Hausdorff bases), forward transfer of copies of `βℕ` and nontrivial convergent
  sequences, and open-subspace reflections for countable tightness, radiality, Fréchet–Urysohn,
  sequentiality, and hereditary paracompactness.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function OnePoint

namespace TopologyByExample.CompactHausdorff

universe u v

/-! ### Shared cross-universe helpers -/

section Helpers

variable {A : Type u} {B : Type v} [TopologicalSpace A] [TopologicalSpace B]

/-- Sequentiality passes backwards along any closed topological embedding across universes. -/
private theorem sequentialSpace_of_isClosedEmbedding {f : A → B} (hf : IsClosedEmbedding f)
    [SequentialSpace B] : SequentialSpace A := ⟨fun F hFseq ↦ by
  have hcl : IsClosed (f '' F) := by
    refine IsSeqClosed.isClosed fun u b hu hub ↦ ?_
    have hb_range : b ∈ range f :=
      hf.isClosed_range.mem_of_tendsto hub
        (Eventually.of_forall fun n ↦ by
          obtain ⟨a, _, ha⟩ := hu n
          exact ⟨a, ha⟩)
    obtain ⟨a, rfl⟩ := hb_range
    choose v hvF hveq using hu
    have hvtend : Tendsto v atTop (𝓝 a) := by
      rw [hf.isInducing.tendsto_nhds_iff]
      simpa only [Function.comp_def, hveq] using hub
    exact ⟨a, hFseq hvF hvtend, rfl⟩
  have hEq : F = f ⁻¹' (f '' F) := (hf.injective.preimage_image F).symm
  rw [hEq]
  exact hcl.preimage hf.continuous⟩

/-- Sequential compactness passes backwards along any closed topological embedding across
universes. -/
private theorem seqCompactSpace_of_isClosedEmbedding {f : A → B} (hf : IsClosedEmbedding f)
    [SeqCompactSpace B] : SeqCompactSpace A := ⟨fun u _ ↦ by
  obtain ⟨b, -, φ, hφ, hlim⟩ :=
    isSeqCompact_univ (x := f ∘ u) (fun _ ↦ mem_univ _)
  have hb_range : b ∈ range f :=
    hf.isClosed_range.mem_of_tendsto hlim (Eventually.of_forall fun k ↦ ⟨u (φ k), rfl⟩)
  obtain ⟨a, rfl⟩ := hb_range
  refine ⟨a, mem_univ _, φ, hφ, ?_⟩
  rw [hf.isInducing.tendsto_nhds_iff]
  exact hlim⟩

/-- Pullback of a topological basis along an inducing map across universes. -/
private theorem isTopologicalBasis_preimage_inducing {f : A → B} (hf : IsInducing f)
    {C : Set (Set B)} (hC : IsTopologicalBasis C) :
    IsTopologicalBasis ((fun U ↦ f ⁻¹' U) '' C) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨U, hUC, rfl⟩
    exact (hC.isOpen hUC).preimage hf.continuous
  · intro a W haW hWo
    rw [hf.isOpen_iff] at hWo
    obtain ⟨V, hVo, rfl⟩ := hWo
    obtain ⟨U, hUC, haU, hUV⟩ := hC.isOpen_iff.1 hVo (f a) haW
    exact ⟨f ⁻¹' U, ⟨U, hUC, rfl⟩, haU, preimage_mono hUV⟩

/-- Weight at most `𝔠` passes backwards along any inducing map across universes. -/
private theorem weightAtMostContinuum_of_inducing {f : A → B} (hf : IsInducing f)
    [hB : WeightAtMostContinuum B] : WeightAtMostContinuum A := by
  obtain ⟨C, hC, hCcard⟩ := hB.out
  refine ⟨⟨(fun U ↦ f ⁻¹' U) '' C, isTopologicalBasis_preimage_inducing hf hC, ?_⟩⟩
  have h1 : Cardinal.lift.{v, u} #((fun U ↦ f ⁻¹' U) '' C) ≤ Cardinal.lift.{u, v} #C := by
    have hsurj : Surjective (fun U : C ↦
        (⟨f ⁻¹' U.val, ⟨U.val, U.property, rfl⟩⟩ : (fun U ↦ f ⁻¹' U) '' C)) := by
      rintro ⟨_, U, hU, rfl⟩
      exact ⟨⟨U, hU⟩, rfl⟩
    exact Cardinal.lift_mk_le'.2 ⟨⟨Function.surjInv hsurj, Function.injective_surjInv hsurj⟩⟩
  have h2 : Cardinal.lift.{u, v} #C ≤ (𝔠 : Cardinal.{max u v}) := by
    simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{u, v}.2 hCcard
  have h3 := h1.trans h2
  rw [← Cardinal.lift_continuum.{v, u}] at h3
  exact Cardinal.lift_le.{v, u}.1 h3

/-- Countable tightness passes backwards along any topological embedding across universes. -/
private theorem countablyTightSpace_of_embedding {f : A → B} (hf : IsEmbedding f)
    [hB : CountablyTightSpace B] : CountablyTightSpace A := ⟨fun S a ha ↦ by
  have ha' : f a ∈ closure (f '' S) := by
    rw [hf.isInducing.closure_eq_preimage_closure_image] at ha
    exact ha
  obtain ⟨C, hCsub, hCc, haC⟩ := hB.out (f '' S) (f a) ha'
  refine ⟨f ⁻¹' C, fun x hx ↦ ?_, hCc.preimage hf.injective, ?_⟩
  · obtain ⟨y, hyS, hyx⟩ := hCsub hx
    exact hf.injective hyx ▸ hyS
  · rw [hf.isInducing.closure_eq_preimage_closure_image]
    have hEq : f '' (f ⁻¹' C) = C := by
      ext b
      constructor
      · rintro ⟨x, hx, rfl⟩; exact hx
      · intro hb
        obtain ⟨x, _, rfl⟩ := hCsub hb
        exact ⟨x, hb, rfl⟩
    change f a ∈ closure (f '' (f ⁻¹' C))
    rwa [hEq]⟩

/-- Radiality passes backwards along any topological embedding across universes. -/
private theorem radialSpace_of_embedding {f : A → B} (hf : IsEmbedding f)
    [hB : RadialSpace B] : RadialSpace A := ⟨fun S a ha ↦ by
  have ha' : f a ∈ closure (f '' S) := by
    rw [hf.isInducing.closure_eq_preimage_closure_image] at ha
    exact ha
  obtain ⟨T, hTne, hTlo, hTwf, hTsub, hTtend⟩ := hB.out (f '' S) (f a) ha'
  let _ : LinearOrder T := hTlo
  have : WellFoundedLT T := hTwf
  have : Nonempty T := hTne
  have hmem : ∀ t : T, ∃ x ∈ S, f x = t.val := fun t ↦ hTsub t.property
  choose g hgS hgeq using hmem
  refine exists_wellOrdered_subset_of_net (I := T) (f := g) hgS ?_
  rw [hf.isInducing.tendsto_nhds_iff]
  simpa only [Function.comp_def, hgeq] using hTtend⟩

/-- Hereditary paracompactness passes backwards along any topological embedding. -/
private theorem hereditarilyParacompactSpace_of_embedding {f : A → B} (hf : IsEmbedding f)
    [hB : HereditarilyParacompactSpace B] : HereditarilyParacompactSpace A := ⟨fun S ↦ by
  have hemb : IsEmbedding (fun x : S ↦ f x.val) := hf.comp IsEmbedding.subtypeVal
  have hEq : range (fun x : S ↦ f x.val) = f '' S := by
    ext b
    simp only [mem_range, mem_image, Subtype.exists]
    exact ⟨fun ⟨a, ha, h⟩ ↦ ⟨a, ha, h⟩, fun ⟨a, ha, h⟩ ↦ ⟨a, ha, h⟩⟩
  have hhomeo : S ≃ₜ (f '' S : Set B) :=
    hemb.toHomeomorph.trans (Homeomorph.setCongr hEq)
  have : ParacompactSpace (f '' S : Set B) := hB.out (f '' S)
  exact (Homeomorph.paracompactSpace_iff hhomeo).2 inferInstance⟩

/-- Hereditary separability passes backwards along any topological embedding. -/
private theorem hereditarilySeparableSpace_of_embedding {f : A → B} (hf : IsEmbedding f)
    [hB : HereditarilySeparableSpace B] : HereditarilySeparableSpace A := ⟨fun S ↦ by
  have hemb : IsEmbedding (fun x : S ↦ f x.val) := hf.comp IsEmbedding.subtypeVal
  have hEq : range (fun x : S ↦ f x.val) = f '' S := by
    ext b
    simp only [mem_range, mem_image, Subtype.exists]
    exact ⟨fun ⟨a, ha, h⟩ ↦ ⟨a, ha, h⟩, fun ⟨a, ha, h⟩ ↦ ⟨a, ha, h⟩⟩
  have hhomeo : S ≃ₜ (f '' S : Set B) :=
    hemb.toHomeomorph.trans (Homeomorph.setCongr hEq)
  have : SeparableSpace (f '' S : Set B) := hB.out (f '' S)
  exact (Homeomorph.separableSpace_iff hhomeo).2 inferInstance⟩

end Helpers

/-! ### Section 1: Disjoint sum (`X ⊕ Y`) transfers -/

section SumTransfers

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- A disjoint sum is sequential if and only if both summands are sequential. -/
theorem sum_sequential_iff :
    SequentialSpace (X ⊕ Y) ↔ SequentialSpace X ∧ SequentialSpace Y := by
  constructor
  · intro _
    exact ⟨sequentialSpace_of_isClosedEmbedding (IsClosedEmbedding.inl (Y := Y)),
      sequentialSpace_of_isClosedEmbedding (IsClosedEmbedding.inr (X := X))⟩
  · rintro ⟨_, _⟩
    refine ⟨fun F hFseq ↦ ?_⟩
    rw [isClosed_sum_iff]
    exact ⟨IsSeqClosed.isClosed fun u x hu hx ↦
        hFseq hu (continuous_inl.continuousAt.tendsto.comp hx),
      IsSeqClosed.isClosed fun u y hu hy ↦
        hFseq hu (continuous_inr.continuousAt.tendsto.comp hy)⟩

/-- A disjoint sum is sequentially compact if and only if both summands are sequentially
compact. -/
theorem sum_sequentiallyCompact_iff :
    SeqCompactSpace (X ⊕ Y) ↔ SeqCompactSpace X ∧ SeqCompactSpace Y := by
  constructor
  · intro _
    exact ⟨seqCompactSpace_of_isClosedEmbedding (IsClosedEmbedding.inl (Y := Y)),
      seqCompactSpace_of_isClosedEmbedding (IsClosedEmbedding.inr (X := X))⟩
  · rintro ⟨hX, hY⟩
    rw [← isSeqCompact_univ_iff]
    have huniv : (Set.univ : Set (X ⊕ Y)) =
        (Sum.inl '' (Set.univ : Set X)) ∪ (Sum.inr '' (Set.univ : Set Y)) := by
      ext z
      cases z with
      | inl x => simp
      | inr y => simp
    rw [huniv]
    exact (hX.isSeqCompact_univ.image continuous_inl.seqContinuous).union
      (hY.isSeqCompact_univ.image continuous_inr.seqContinuous)

end SumTransfers

/-! ### Section 2: Closed-point wedge (`ClosedPointWedge X Y`) transfers -/

section WedgeTransfers

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- A closed-point wedge is sequential if and only if both summands are sequential. -/
theorem wedge_sequential_iff :
    SequentialSpace (ClosedPointWedge X Y) ↔ SequentialSpace X ∧ SequentialSpace Y := by
  rw [Homeomorph.sequentialSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))]
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  have hx₀ : IsClosed ({x₀} : Set X) := ClosedPointWedge.isClosed_canonicalBasepoint hX
  have hy₀ : IsClosed ({y₀} : Set Y) := ClosedPointWedge.isClosed_canonicalBasepoint hY
  constructor
  · intro _
    exact ⟨sequentialSpace_of_isClosedEmbedding (WedgeAt.isClosedEmbedding_inl (x₀ := x₀) hy₀),
      sequentialSpace_of_isClosedEmbedding (WedgeAt.isClosedEmbedding_inr (y₀ := y₀) hx₀)⟩
  · rintro ⟨_, _⟩
    refine ⟨fun F hFseq ↦ ?_⟩
    rw [WedgeAt.isClosed_iff]
    exact ⟨IsSeqClosed.isClosed fun u x hu hx ↦
        hFseq hu (WedgeAt.continuous_inl.continuousAt.tendsto.comp hx),
      IsSeqClosed.isClosed fun u y hu hy ↦
        hFseq hu (WedgeAt.continuous_inr.continuousAt.tendsto.comp hy)⟩

/-- A closed-point wedge is sequentially compact if and only if both summands are sequentially
compact. -/
theorem wedge_sequentiallyCompact_iff :
    SeqCompactSpace (ClosedPointWedge X Y) ↔ SeqCompactSpace X ∧ SeqCompactSpace Y :=
  ClosedPointWedge.seqCompactSpace_iff

end WedgeTransfers

/-! ### Section 3: Binary product (`X × Y`) transfers -/

section ProductTransfers

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of a hereditarily separable space with a second-countable space is hereditarily
separable. -/
theorem product_hereditarilySeparable_of_secondCountable_right
    [hX : HereditarilySeparableSpace X] [SecondCountableTopology Y] :
    HereditarilySeparableSpace (X × Y) := ⟨fun S ↦ by
  classical
  let B : Set (Set Y) := countableBasis Y
  have hB : IsTopologicalBasis B := isBasis_countableBasis Y
  have hBc : B.Countable := countable_countableBasis Y
  have : Countable B := hBc.to_subtype
  have hD : ∀ U : B, ∃ D : Set X,
      D ⊆ Prod.fst '' (S ∩ (Set.univ ×ˢ U.val)) ∧ D.Countable ∧
        Prod.fst '' (S ∩ (Set.univ ×ˢ U.val)) ⊆ closure D := by
    intro U
    let T : Set X := Prod.fst '' (S ∩ (Set.univ ×ˢ U.val))
    have : SeparableSpace T := hX.out T
    obtain ⟨C, hCc, hCd⟩ := exists_countable_dense T
    refine ⟨Subtype.val '' C, Subtype.coe_image_subset T C, hCc.image _, fun x hxT ↦ ?_⟩
    exact image_closure_subset_closure_image continuous_subtypeVal
      ⟨⟨x, hxT⟩, hCd.closure_eq ▸ mem_univ _, rfl⟩
  choose D hDsub hDc hDcl using hD
  have hlift : ∀ (U : B) (x : D U), ∃ y : Y, (x.val, y) ∈ S ∧ y ∈ U.val := by
    intro U x
    obtain ⟨⟨a, b⟩, ⟨habS, -, hbU⟩, ha⟩ := hDsub U x.property
    exact ⟨b, ha ▸ habS, hbU⟩
  choose ylift hyliftS hyliftU using hlift
  let E : Set (X × Y) := ⋃ U : B, range (fun x : D U ↦ (x.val, ylift U x))
  have hES : E ⊆ S := by
    rintro _ ⟨_, ⟨U, rfl⟩, x, rfl⟩
    exact hyliftS U x
  have hEc : E.Countable := by
    refine countable_iUnion fun U ↦ ?_
    have : Countable (D U) := (hDc U).to_subtype
    exact countable_range _
  refine ⟨⟨Subtype.val ⁻¹' E, hEc.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_closure_eq]
  refine eq_univ_of_forall fun p ↦ ?_
  rw [mem_closure_iff]
  intro W hWo hpW
  rw [isOpen_induced_iff] at hWo
  obtain ⟨O, hOo, rfl⟩ := hWo
  obtain ⟨U₁, U₂, hU₁o, hU₂o, hp₁U₁, hp₂U₂, hU₁U₂⟩ :=
    isOpen_prod_iff.1 hOo p.val.1 p.val.2 hpW
  obtain ⟨V, hVB, hp₂V, hVU₂⟩ := hB.isOpen_iff.1 hU₂o p.val.2 hp₂U₂
  let U : B := ⟨V, hVB⟩
  have hp₁T : p.val.1 ∈ Prod.fst '' (S ∩ (Set.univ ×ˢ U.val)) :=
    ⟨p.val, ⟨p.property, trivial, hp₂V⟩, rfl⟩
  obtain ⟨x, hxU₁, hxD⟩ := mem_closure_iff.1 (hDcl U hp₁T) U₁ hU₁o hp₁U₁
  let q : X × Y := (x, ylift U ⟨x, hxD⟩)
  have hqE : q ∈ E := mem_iUnion.2 ⟨U, ⟨⟨x, hxD⟩, rfl⟩⟩
  have hqS : q ∈ S := hES hqE
  have hqO : q ∈ O := hU₁U₂ ⟨hxU₁, hVU₂ (hyliftU U ⟨x, hxD⟩)⟩
  exact ⟨⟨q, hqS⟩, hqO, hqE⟩⟩

/-- The product of a second-countable space with a hereditarily separable space is hereditarily
separable. -/
theorem product_hereditarilySeparable_of_secondCountable_left
    [SecondCountableTopology X] [HereditarilySeparableSpace Y] :
    HereditarilySeparableSpace (X × Y) := by
  have : HereditarilySeparableSpace (Y × X) :=
    product_hereditarilySeparable_of_secondCountable_right
  exact (Homeomorph.hereditarilySeparableSpace_iff (Homeomorph.prodComm X Y)).2 this

/-- Sequentiality passes from a product `X × Y` to `X` when `Y` is nonempty. -/
theorem product_sequential_left [Nonempty Y] [SequentialSpace (X × Y)] :
    SequentialSpace X := ⟨fun F hFseq ↦ by
  have hcl : IsClosed (Prod.fst ⁻¹' F : Set (X × Y)) :=
    IsSeqClosed.isClosed fun u p hu hp ↦
      hFseq hu (continuous_fst.continuousAt.tendsto.comp hp)
  exact hcl.preimage (continuous_id.prodMk (continuous_const (y := Classical.arbitrary Y)))⟩

/-- Sequentiality passes from a product `X × Y` to `Y` when `X` is nonempty. -/
theorem product_sequential_right [Nonempty X] [SequentialSpace (X × Y)] :
    SequentialSpace Y := ⟨fun F hFseq ↦ by
  have hcl : IsClosed (Prod.snd ⁻¹' F : Set (X × Y)) :=
    IsSeqClosed.isClosed fun u p hu hp ↦
      hFseq hu (continuous_snd.continuousAt.tendsto.comp hp)
  exact hcl.preimage ((continuous_const (y := Classical.arbitrary X)).prodMk continuous_id)⟩

/-- The product of a sequential space with a compact Hausdorff first-countable space is
sequential. -/
theorem product_sequential_of_compact_t2_firstCountable_right [SequentialSpace X]
    [CompactSpace Y] [T2Space Y] [FirstCountableTopology Y] :
    SequentialSpace (X × Y) := ⟨fun S hSseq ↦ by
  classical
  rw [← closure_subset_iff_isClosed]
  rintro ⟨x₀, y₀⟩ hxy₀
  obtain ⟨U, hUbas, hUanti⟩ := (𝓝 y₀).exists_antitone_basis
  have hKex : ∀ n : ℕ, ∃ K : Set Y, K ∈ 𝓝 y₀ ∧ IsClosed K ∧ K ⊆ U n := fun n ↦
    exists_mem_nhds_isClosed_subset (hUbas.mem_of_mem trivial)
  choose K hKnhds hKclosed hKU using hKex
  have hx₀A : ∀ n : ℕ, ∃ y ∈ K n, (x₀, y) ∈ S := by
    intro n
    let A : Set X := Prod.fst '' (S ∩ (Set.univ ×ˢ K n))
    have hAseq : IsSeqClosed A := by
      intro u x hu hux
      choose v hvS hvK using fun k ↦ show ∃ y, (u k, y) ∈ S ∧ y ∈ K n by
        obtain ⟨⟨a, b⟩, ⟨habS, -, hbK⟩, ha⟩ := hu k
        exact ⟨b, ha ▸ habS, hbK⟩
      have hKseq : IsSeqCompact (K n) := (hKclosed n).isCompact.isSeqCompact
      obtain ⟨y, hyK, φ, hφ_mono, hylim⟩ := hKseq hvK
      have hpair : Tendsto (fun k ↦ (u (φ k), v (φ k))) atTop (𝓝 (x, y)) :=
        (hux.comp hφ_mono.tendsto_atTop).prodMk_nhds hylim
      have hmem : (x, y) ∈ S := hSseq (fun k ↦ hvS (φ k)) hpair
      exact ⟨(x, y), ⟨hmem, trivial, hyK⟩, rfl⟩
    have hAclosed : IsClosed A := hAseq.isClosed
    have hx₀cl : x₀ ∈ closure A := by
      rw [mem_closure_iff]
      intro O hOo hx₀O
      have hnhds : O ×ˢ K n ∈ 𝓝 (x₀, y₀) := prod_mem_nhds (hOo.mem_nhds hx₀O) (hKnhds n)
      obtain ⟨⟨a, b⟩, ⟨haO, hbK⟩, habS⟩ := (mem_closure_iff_nhds.1 hxy₀ _ hnhds)
      exact ⟨a, haO, ⟨(a, b), ⟨habS, trivial, hbK⟩, rfl⟩⟩
    have hx₀mem : x₀ ∈ A := hAclosed.closure_eq ▸ hx₀cl
    obtain ⟨⟨a, b⟩, ⟨habS, -, hbK⟩, ha⟩ := hx₀mem
    exact ⟨b, hbK, ha ▸ habS⟩
  choose y hyK hyS using hx₀A
  have hytend : Tendsto y atTop (𝓝 y₀) := by
    rw [hUbas.tendsto_right_iff]
    intro n _
    exact eventually_atTop.2 ⟨n, fun m hm ↦ hUanti hm (hKU m (hyK m))⟩
  exact hSseq hyS (tendsto_const_nhds.prodMk_nhds hytend)⟩

/-- The product of a compact Hausdorff first-countable space with a sequential space is
sequential. -/
theorem product_sequential_of_compact_t2_firstCountable_left
    [CompactSpace X] [T2Space X] [FirstCountableTopology X] [SequentialSpace Y] :
    SequentialSpace (X × Y) := by
  have : SequentialSpace (Y × X) := product_sequential_of_compact_t2_firstCountable_right
  exact (Homeomorph.sequentialSpace_iff (Homeomorph.prodComm X Y)).2 this

/-- The product of a sequential space with a compact Hausdorff second-countable space is
sequential. -/
theorem product_sequential_of_compact_t2_secondCountable_right [SequentialSpace X]
    [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y] :
    SequentialSpace (X × Y) :=
  product_sequential_of_compact_t2_firstCountable_right

/-- The product of a compact Hausdorff second-countable space with a sequential space is
sequential. -/
theorem product_sequential_of_compact_t2_secondCountable_left
    [CompactSpace X] [T2Space X] [SecondCountableTopology X] [SequentialSpace Y] :
    SequentialSpace (X × Y) :=
  product_sequential_of_compact_t2_firstCountable_left

end ProductTransfers

/-! ### Section 4: Uniform-height cone (`UniformCone X`) transfers -/

section UniformConeTransfers

variable {X : Type u} [TopologicalSpace X]

/-- `UniformCone X` is hereditarily separable if and only if `X` is hereditarily separable. -/
theorem uniformCone_hereditarilySeparable_iff :
    HereditarilySeparableSpace (UniformCone X) ↔ HereditarilySeparableSpace X := by
  constructor
  · intro _
    exact hereditarilySeparableSpace_of_embedding UniformCone.isEmbedding_base
  · intro _
    have hcyl : HereditarilySeparableSpace (X × ConeHeight) :=
      product_hereditarilySeparable_of_secondCountable_right
    refine ⟨fun S ↦ ?_⟩
    let S₀ : Set (X × ConeHeight) := UniformCone.of ⁻¹' S
    have : SeparableSpace S₀ := hcyl.out S₀
    obtain ⟨C, hCc, hCd⟩ := exists_countable_dense S₀
    let D₀ : Set (UniformCone X) := (fun p : S₀ ↦ UniformCone.of p.val) '' C
    have hD₀S : D₀ ⊆ S := by
      rintro _ ⟨p, -, rfl⟩
      exact p.property
    have hD₀c : D₀.Countable := hCc.image _
    by_cases hapex : UniformCone.apex ∈ S
    · let D : Set (UniformCone X) := insert UniformCone.apex D₀
      refine ⟨⟨Subtype.val ⁻¹' D, (hD₀c.insert _).preimage Subtype.val_injective, ?_⟩⟩
      rw [dense_iff_closure_eq]
      refine eq_univ_of_forall fun ⟨z, hzS⟩ ↦ ?_
      cases z with
      | none =>
        exact subset_closure (mem_insert UniformCone.apex D₀)
      | some p =>
        rw [mem_closure_iff]
        intro W hWo hzW
        rw [isOpen_induced_iff] at hWo
        obtain ⟨O, hOo, rfl⟩ := hWo
        have hpO : p ∈ UniformCone.of ⁻¹' O := hzW
        have hpS₀ : p ∈ S₀ := hzS
        have hopenS₀ : IsOpen (Subtype.val ⁻¹' (UniformCone.of ⁻¹' O) : Set S₀) :=
          (hOo.preimage UniformCone.continuous_of).preimage continuous_subtypeVal
        obtain ⟨q, hqO, hqC⟩ :=
          mem_closure_iff.1 (hCd.closure_eq ▸ mem_univ (⟨p, hpS₀⟩ : S₀)) _ hopenS₀ hpO
        refine ⟨⟨UniformCone.of q.val, q.property⟩, hqO, ?_⟩
        exact mem_insert_of_mem _ ⟨q, hqC, rfl⟩
    · refine ⟨⟨Subtype.val ⁻¹' D₀, hD₀c.preimage Subtype.val_injective, ?_⟩⟩
      rw [dense_iff_closure_eq]
      refine eq_univ_of_forall fun ⟨z, hzS⟩ ↦ ?_
      cases z with
      | none =>
        exact False.elim (hapex hzS)
      | some p =>
        rw [mem_closure_iff]
        intro W hWo hzW
        rw [isOpen_induced_iff] at hWo
        obtain ⟨O, hOo, rfl⟩ := hWo
        have hpO : p ∈ UniformCone.of ⁻¹' O := hzW
        have hpS₀ : p ∈ S₀ := hzS
        have hopenS₀ : IsOpen (Subtype.val ⁻¹' (UniformCone.of ⁻¹' O) : Set S₀) :=
          (hOo.preimage UniformCone.continuous_of).preimage continuous_subtypeVal
        obtain ⟨q, hqO, hqC⟩ :=
          mem_closure_iff.1 (hCd.closure_eq ▸ mem_univ (⟨p, hpS₀⟩ : S₀)) _ hopenS₀ hpO
        exact ⟨⟨UniformCone.of q.val, q.property⟩, hqO, ⟨q, hqC, rfl⟩⟩

/-- `UniformCone X` is sequentially compact whenever `X` is sequentially compact. -/
theorem uniformCone_sequentiallyCompact_of_arg [SeqCompactSpace X] :
    SeqCompactSpace (UniformCone X) :=
  uniformCone_seqCompact_iff.2 inferInstance

end UniformConeTransfers

/-! ### Section 5: One-point compactification (`OnePoint X`) transfers -/

section OnePointTransfers

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- `#(OnePoint X) ≤ 𝔠 ↔ #X ≤ 𝔠`. -/
theorem onePoint_cardinalityAtMostContinuum_iff :
    Cardinal.mk (OnePoint X) ≤ Cardinal.continuum ↔ Cardinal.mk X ≤ Cardinal.continuum := by
  constructor
  · intro h
    exact (Cardinal.mk_le_of_injective OnePoint.coe_injective).trans h
  · intro h
    have heq : Cardinal.mk (OnePoint X) = Cardinal.mk X + 1 := Cardinal.mk_option
    rw [heq]
    have h1 : (1 : Cardinal.{u}) ≤ Cardinal.continuum :=
      Cardinal.one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le
    exact Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le h h1

/-- `OnePoint X` is hereditarily separable if and only if `X` is hereditarily separable. -/
theorem onePoint_hereditarilySeparable_iff :
    HereditarilySeparableSpace (OnePoint X) ↔ HereditarilySeparableSpace X := by
  constructor
  · intro _
    exact hereditarilySeparableSpace_of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding
  · intro hX
    refine ⟨fun S ↦ ?_⟩
    let S₀ : Set X := ((↑) : X → OnePoint X) ⁻¹' S
    have : SeparableSpace S₀ := hX.out S₀
    obtain ⟨C, hCc, hCd⟩ := exists_countable_dense S₀
    let D₀ : Set (OnePoint X) := (fun x : S₀ ↦ (x.val : OnePoint X)) '' C
    have hD₀c : D₀.Countable := hCc.image _
    by_cases hinf : (∞ : OnePoint X) ∈ S
    · let D : Set (OnePoint X) := insert ∞ D₀
      refine ⟨⟨Subtype.val ⁻¹' D, (hD₀c.insert _).preimage Subtype.val_injective, ?_⟩⟩
      rw [dense_iff_closure_eq]
      refine eq_univ_of_forall fun ⟨z, hzS⟩ ↦ ?_
      cases z with
      | infty =>
        exact subset_closure (mem_insert ∞ D₀)
      | coe x =>
        rw [mem_closure_iff]
        intro W hWo hzW
        rw [isOpen_induced_iff] at hWo
        obtain ⟨O, hOo, rfl⟩ := hWo
        have hxO : x ∈ ((↑) : X → OnePoint X) ⁻¹' O := hzW
        have hxS₀ : x ∈ S₀ := hzS
        have hopenS₀ : IsOpen (Subtype.val ⁻¹' (((↑) : X → OnePoint X) ⁻¹' O) : Set S₀) :=
          (hOo.preimage OnePoint.continuous_coe).preimage continuous_subtypeVal
        obtain ⟨y, hyO, hyC⟩ :=
          mem_closure_iff.1 (hCd.closure_eq ▸ mem_univ (⟨x, hxS₀⟩ : S₀)) _ hopenS₀ hxO
        refine ⟨⟨(y.val : OnePoint X), y.property⟩, hyO, ?_⟩
        exact mem_insert_of_mem _ ⟨y, hyC, rfl⟩
    · refine ⟨⟨Subtype.val ⁻¹' D₀, hD₀c.preimage Subtype.val_injective, ?_⟩⟩
      rw [dense_iff_closure_eq]
      refine eq_univ_of_forall fun ⟨z, hzS⟩ ↦ ?_
      cases z with
      | infty =>
        exact False.elim (hinf hzS)
      | coe x =>
        rw [mem_closure_iff]
        intro W hWo hzW
        rw [isOpen_induced_iff] at hWo
        obtain ⟨O, hOo, rfl⟩ := hWo
        have hxO : x ∈ ((↑) : X → OnePoint X) ⁻¹' O := hzW
        have hxS₀ : x ∈ S₀ := hzS
        have hopenS₀ : IsOpen (Subtype.val ⁻¹' (((↑) : X → OnePoint X) ⁻¹' O) : Set S₀) :=
          (hOo.preimage OnePoint.continuous_coe).preimage continuous_subtypeVal
        obtain ⟨y, hyO, hyC⟩ :=
          mem_closure_iff.1 (hCd.closure_eq ▸ mem_univ (⟨x, hxS₀⟩ : S₀)) _ hopenS₀ hxO
        exact ⟨⟨(y.val : OnePoint X), y.property⟩, hyO, ⟨y, hyC, rfl⟩⟩

/-- For a weakly locally compact Hausdorff space `X`, `OnePoint X` has weight at most `𝔠` if and
only if `X` has weight at most `𝔠`. -/
theorem onePoint_weightAtMostContinuum_iff_of_locallyCompact_t2
    [WeaklyLocallyCompactSpace X] [T2Space X] :
    WeightAtMostContinuum (OnePoint X) ↔ WeightAtMostContinuum X := by
  constructor
  · intro _
    exact weightAtMostContinuum_of_inducing OnePoint.isOpenEmbedding_coe.isInducing
  · intro hX
    classical
    obtain ⟨B, hB, hBcard⟩ := hX.out
    let Bcpt : Set (Set X) := {U ∈ B | IsCompact (closure U)}
    have hBcpt_basis : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
        ∃ V ∈ Bcpt, x ∈ V ∧ V ⊆ U := by
      intro x U hUo hxU
      obtain ⟨C, hCcomp, hCnhds⟩ := exists_compact_mem_nhds x
      have hO : IsOpen (U ∩ interior C) := hUo.inter isOpen_interior
      have hxO : x ∈ U ∩ interior C := ⟨hxU, mem_interior_iff_mem_nhds.2 hCnhds⟩
      obtain ⟨V, hVB, hxV, hVO⟩ := hB.isOpen_iff.1 hO x hxO
      have hVC : closure V ⊆ C :=
        closure_minimal (hVO.trans (inter_subset_right.trans interior_subset)) hCcomp.isClosed
      exact ⟨V, ⟨hVB, hCcomp.of_isClosed_subset isClosed_closure hVC⟩, hxV,
        hVO.trans inter_subset_left⟩
    let B₁ : Set (Set (OnePoint X)) := (fun U ↦ ((↑) : X → OnePoint X) '' U) '' Bcpt
    let mkInf : Finset Bcpt → Set (OnePoint X) := fun F ↦
      (((↑) : X → OnePoint X) '' (⋃ U ∈ F, closure U.val))ᶜ
    let B₂ : Set (Set (OnePoint X)) := range mkInf
    refine ⟨⟨B₁ ∪ B₂, ?_, ?_⟩⟩
    · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · rintro W (⟨U, hU, rfl⟩ | ⟨F, rfl⟩)
        · exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (hB.isOpen hU.1)
        · have hinfW : (∞ : OnePoint X) ∈ mkInf F := by
            rintro ⟨x, -, hx⟩
            exact OnePoint.coe_ne_infty x hx
          rw [OnePoint.isOpen_iff_of_mem hinfW]
          have hpre : (((↑) : X → OnePoint X) ⁻¹' mkInf F)ᶜ =
              ⋃ U ∈ F, closure U.val := by
            ext x
            simp [mkInf]
          rw [hpre]
          exact ⟨isClosed_biUnion_finset fun U _ ↦ isClosed_closure,
            F.isCompact_biUnion fun U _ ↦ U.property.2⟩
      · intro z W hzW hWo
        cases z with
        | coe x =>
          have hxpre : x ∈ ((↑) : X → OnePoint X) ⁻¹' W := hzW
          obtain ⟨V, hVBcpt, hxV, hVW⟩ := hBcpt_basis x (((↑) : X → OnePoint X) ⁻¹' W)
            (hWo.preimage OnePoint.continuous_coe) hxpre
          refine ⟨((↑) : X → OnePoint X) '' V, Or.inl ⟨V, hVBcpt, rfl⟩, ⟨x, hxV, rfl⟩, ?_⟩
          rintro _ ⟨y, hyV, rfl⟩
          exact hVW hyV
        | infty =>
          have hK : IsCompact (((↑) : X → OnePoint X) ⁻¹' W)ᶜ :=
            ((OnePoint.isOpen_iff_of_mem hzW).1 hWo).2
          have hcov : (((↑) : X → OnePoint X) ⁻¹' W)ᶜ ⊆ ⋃ U : Bcpt, U.val := by
            intro x _
            obtain ⟨V, hV, hxV, -⟩ := hBcpt_basis x Set.univ isOpen_univ trivial
            exact mem_iUnion.2 ⟨⟨V, hV⟩, hxV⟩
          obtain ⟨F, hFcov⟩ := hK.elim_finite_subcover (fun U : Bcpt ↦ U.val)
            (fun U ↦ hB.isOpen U.property.1) hcov
          refine ⟨mkInf F, Or.inr ⟨F, rfl⟩, ?_, ?_⟩
          · rintro ⟨x, -, hx⟩
            exact OnePoint.coe_ne_infty x hx
          · intro w hw
            cases w with
            | infty => exact hzW
            | coe x =>
              by_contra hxW
              have hxU : x ∈ ⋃ U ∈ F, U.val := hFcov hxW
              obtain ⟨U, hUF, hxU'⟩ := mem_iUnion₂.1 hxU
              exact hw ⟨x, mem_iUnion₂.2 ⟨U, hUF, subset_closure hxU'⟩, rfl⟩
    · have hBcpt_le : #Bcpt ≤ 𝔠 :=
        (Cardinal.mk_subtype_mono fun _ h ↦ h.1).trans hBcard
      have hB₁_le : #B₁ ≤ 𝔠 := (Cardinal.mk_image_le).trans hBcpt_le
      have hFin_le : #(Finset Bcpt) ≤ 𝔠 := by
        by_cases hfin : Finite Bcpt
        · have : Finite (Finset Bcpt) := inferInstance
          exact (Cardinal.mk_lt_aleph0 (α := Finset Bcpt)).le.trans Cardinal.aleph0_lt_continuum.le
        · have : Infinite Bcpt := not_finite_iff_infinite.1 hfin
          simpa only [Cardinal.mk_finset_of_infinite] using hBcpt_le
      have hB₂_le : #B₂ ≤ 𝔠 := Cardinal.mk_range_le.trans hFin_le
      exact (Cardinal.mk_union_le B₁ B₂).trans
        (Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le hB₁_le hB₂_le)

/-- If `X` is `T₁` and not Lindelöf, then `OnePoint X` is not first countable. -/
theorem onePoint_not_firstCountable_of_not_lindelof [T1Space X] (h : ¬LindelofSpace X) :
    ¬FirstCountableTopology (OnePoint X) := fun _ ↦ by
  have : SigmaCompactSpace X := sigmaCompactSpace_of_isCountablyGenerated_nhds_infty
  exact h inferInstance

/-- If `X` is `T₁` and not Lindelöf, then `OnePoint X` is not perfectly normal. -/
theorem onePoint_not_perfectlyNormal_of_not_lindelof [T1Space X] (h : ¬LindelofSpace X) :
    ¬PerfectlyNormalSpace (OnePoint X) := fun _ ↦
  onePoint_not_firstCountable_of_not_lindelof h
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- If `X` is Hausdorff, weakly locally compact, and hereditarily paracompact, then `OnePoint X`
is hereditarily paracompact. -/
theorem onePoint_hereditarilyParacompact_of_locallyCompact_t2
    [T2Space X] [WeaklyLocallyCompactSpace X] [hHP : HereditarilyParacompactSpace X] :
    HereditarilyParacompactSpace (OnePoint X) := ⟨fun S ↦ by
  classical
  have : T2Space (OnePoint X) := t2Space_onePoint
  have : RegularSpace (OnePoint X) := inferInstance
  by_cases hinf : (∞ : OnePoint X) ∈ S
  · let S₀ : Set S := {z : S | z.val ≠ ∞}
    have hS₀o : IsOpen S₀ := by
      have hEq : S₀ = Subtype.val ⁻¹' ({∞}ᶜ : Set (OnePoint X)) := rfl
      rw [hEq]
      exact isClosed_singleton.isOpen_compl.preimage continuous_subtypeVal
    let eEmb : IsEmbedding (fun x : (((↑) : X → OnePoint X) ⁻¹' S : Set X) ↦
        (⟨⟨(x.val : OnePoint X), x.property⟩, OnePoint.coe_ne_infty x.val⟩ : S₀)) := by
      have h1 : IsEmbedding (fun x : (((↑) : X → OnePoint X) ⁻¹' S : Set X) ↦
          (x.val : OnePoint X)) :=
        OnePoint.isOpenEmbedding_coe.isEmbedding.comp IsEmbedding.subtypeVal
      have h2 : IsEmbedding (fun y : S₀ ↦ y.val.val) :=
        IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
      exact h2.of_comp_iff.1 h1
    have heSurj : Surjective (fun x : (((↑) : X → OnePoint X) ⁻¹' S : Set X) ↦
        (⟨⟨(x.val : OnePoint X), x.property⟩, OnePoint.coe_ne_infty x.val⟩ : S₀)) := by
      rintro ⟨⟨z, hzS⟩, hzne⟩
      cases z with
      | infty => exact False.elim (hzne rfl)
      | coe x => exact ⟨⟨x, hzS⟩, rfl⟩
    let hS₀homeo : (((↑) : X → OnePoint X) ⁻¹' S : Set X) ≃ₜ S₀ :=
      eEmb.toHomeomorphOfSurjective heSurj
    have hPS₀ : ParacompactSpace S₀ :=
      (Homeomorph.paracompactSpace_iff hS₀homeo).1 (hHP.out (((↑) : X → OnePoint X) ⁻¹' S))
    let j : S₀ → S := Subtype.val
    have hj_open : IsOpenEmbedding j := hS₀o.isOpenEmbedding_subtypeVal
    refine paracompactSpace_iff_sets.2 fun 𝒰 h𝒰o h𝒰cov ↦ ?_
    let zInf : S := ⟨∞, hinf⟩
    obtain ⟨U₀, hU₀, hzInfU₀⟩ := mem_sUnion.1 (h𝒰cov.symm ▸ mem_univ zInf : zInf ∈ ⋃₀ 𝒰)
    obtain ⟨V₀, hV₀o, hU₀eq⟩ := isOpen_induced_iff.1 (h𝒰o U₀ hU₀)
    have hinfV₀ : (∞ : OnePoint X) ∈ V₀ := by
      rw [← hU₀eq] at hzInfU₀
      exact hzInfU₀
    obtain ⟨K, hKnhds, hKc, hKV₀⟩ := exists_mem_nhds_isClosed_subset (hV₀o.mem_nhds hinfV₀)
    obtain ⟨W, hWK, hWo, hinfW⟩ := mem_nhds_iff.1 hKnhds
    let K_S : Set S := Subtype.val ⁻¹' K
    let W_S : Set S := Subtype.val ⁻¹' W
    have hK_Sc : IsClosed K_S := hKc.preimage continuous_subtypeVal
    have hW_So : IsOpen W_S := hWo.preimage continuous_subtypeVal
    have hW_SK : W_S ⊆ K_S := preimage_mono hWK
    have hK_SU₀ : K_S ⊆ U₀ := hU₀eq ▸ preimage_mono hKV₀
    have hzInfW_S : zInf ∈ W_S := hinfW
    let 𝒞 : Set (Set S₀) := insert (j ⁻¹' U₀) ((fun u ↦ j ⁻¹' (u \ K_S)) '' 𝒰)
    have h𝒞o : ∀ c ∈ 𝒞, IsOpen c := by
      rintro c (rfl | ⟨u, hu, rfl⟩)
      · exact (h𝒰o U₀ hU₀).preimage hj_open.continuous
      · exact ((h𝒰o u hu).sdiff hK_Sc).preimage hj_open.continuous
    have h𝒞cov : ⋃₀ 𝒞 = Set.univ := by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hyK : j y ∈ K_S
      · exact mem_sUnion.2 ⟨j ⁻¹' U₀, mem_insert _ _, hK_SU₀ hyK⟩
      · obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (h𝒰cov.symm ▸ mem_univ (j y) : j y ∈ ⋃₀ 𝒰)
        exact mem_sUnion.2 ⟨j ⁻¹' (u \ K_S), mem_insert_of_mem _ ⟨u, hu, rfl⟩, hyu, hyK⟩
    obtain ⟨ℛ, hℛo, hℛcov, hℛlf, hℛref⟩ := paracompactSpace_iff_sets.1 hPS₀ 𝒞 h𝒞o h𝒞cov
    let ℛ' : Set (Set S₀) := {r ∈ ℛ | Disjoint (j '' r) W_S}
    let 𝒱 : Set (Set S) := insert U₀ ((fun r ↦ j '' r) '' ℛ')
    refine ⟨𝒱, ?_, ?_, ?_, ?_⟩
    · rintro v (hv | ⟨r, hr, rfl⟩)
      · exact hv ▸ h𝒰o U₀ hU₀
      · exact hj_open.isOpenMap _ (hℛo r hr.1)
    · refine eq_univ_of_forall fun z ↦ ?_
      by_cases hzU₀ : z ∈ U₀
      · exact mem_sUnion.2 ⟨U₀, mem_insert _ _, hzU₀⟩
      · have hzne : z.val ≠ ∞ := fun h ↦ hzU₀ (by
          have : z = zInf := Subtype.ext h
          exact this ▸ hzInfU₀)
        let y : S₀ := ⟨z, hzne⟩
        obtain ⟨r, hrℛ, hyr⟩ := mem_sUnion.1 (hℛcov.symm ▸ mem_univ y : y ∈ ⋃₀ ℛ)
        obtain ⟨c, hc𝒞, hrc⟩ := hℛref r hrℛ
        rcases hc𝒞 with rfl | ⟨u, -, rfl⟩
        · exact False.elim (hzU₀ (hrc hyr))
        · have hdisj : Disjoint (j '' r) W_S := by
            rw [disjoint_left]
            rintro _ ⟨a, ha, rfl⟩ haW
            exact (hrc ha).2 (hW_SK haW)
          exact mem_sUnion.2 ⟨j '' r, mem_insert_of_mem _ ⟨r, ⟨hrℛ, hdisj⟩, rfl⟩, ⟨y, hyr, rfl⟩⟩
    · refine locallyFinite_subtype_iff.2 fun z ↦ ?_
      by_cases hzeq : z.val = ∞
      · have hzW : z ∈ W_S := by
          have : z = zInf := Subtype.ext hzeq
          exact this ▸ hzInfW_S
        refine ⟨W_S, hW_So.mem_nhds hzW, (finite_singleton U₀).subset ?_⟩
        rintro v ⟨hv𝒱, w, hwv, hwW⟩
        rcases hv𝒱 with rfl | ⟨r, hr, rfl⟩
        · rfl
        · exact False.elim ((disjoint_left.1 hr.2) hwv hwW)
      · let y : S₀ := ⟨z, hzeq⟩
        obtain ⟨t₀, ht₀, htf⟩ := locallyFinite_subtype_iff.1 hℛlf y
        refine ⟨j '' t₀, hj_open.isOpenMap.image_mem_nhds ht₀,
          ((htf.image (image j)).insert U₀).subset ?_⟩
        rintro v ⟨hv𝒱, w, hwv, hwt⟩
        rcases hv𝒱 with rfl | ⟨r, hr, rfl⟩
        · exact mem_insert _ _
        · obtain ⟨a, har, rfl⟩ := hwv
          obtain ⟨b, hbt₀, hba⟩ := hwt
          have hab : a = b := hj_open.injective hba.symm
          exact mem_insert_of_mem _ ⟨r, ⟨hr.1, a, har, hab ▸ hbt₀⟩, rfl⟩
    · rintro v (hv | ⟨r, hr, rfl⟩)
      · exact ⟨U₀, hU₀, hv.subset⟩
      · obtain ⟨c, hc𝒞, hrc⟩ := hℛref r hr.1
        rcases hc𝒞 with rfl | ⟨u, hu, rfl⟩
        · exact ⟨U₀, hU₀, fun _ ⟨a, ha, hEq⟩ ↦ hEq ▸ hrc ha⟩
        · exact ⟨u, hu, fun _ ⟨a, ha, hEq⟩ ↦ hEq ▸ (hrc ha).1⟩
  · have heEmb : IsEmbedding (fun x : (((↑) : X → OnePoint X) ⁻¹' S : Set X) ↦
        (⟨(x.val : OnePoint X), x.property⟩ : S)) :=
      IsEmbedding.subtypeVal.of_comp_iff.1
        (OnePoint.isOpenEmbedding_coe.isEmbedding.comp IsEmbedding.subtypeVal)
    have heSurj : Surjective (fun x : (((↑) : X → OnePoint X) ⁻¹' S : Set X) ↦
        (⟨(x.val : OnePoint X), x.property⟩ : S)) := by
      rintro ⟨z, hzS⟩
      cases z with
      | infty => exact False.elim (hinf hzS)
      | coe x => exact ⟨⟨x, hzS⟩, rfl⟩
    exact (Homeomorph.paracompactSpace_iff (heEmb.toHomeomorphOfSurjective heSurj)).1
      (hHP.out (((↑) : X → OnePoint X) ⁻¹' S))⟩

/-- If `X` contains a copy of `βℕ`, then so does `OnePoint X`. -/
theorem onePoint_containsBetaNat_of_arg [hX : ContainsBetaNat X] :
    ContainsBetaNat (OnePoint X) := by
  obtain ⟨e, he⟩ := hX.out
  exact ⟨⟨((↑) : X → OnePoint X) ∘ e, OnePoint.isOpenEmbedding_coe.isEmbedding.comp he⟩⟩

/-- If `X` has a nontrivial convergent sequence, then so does `OnePoint X`. -/
theorem onePoint_hasNontrivialConvergentSequence_of_arg
    [hX : HasNontrivialConvergentSequence X] :
    HasNontrivialConvergentSequence (OnePoint X) := by
  obtain ⟨f, x, hfinj, hftend⟩ := hX.out
  exact ⟨⟨((↑) : X → OnePoint X) ∘ f, (x : OnePoint X), OnePoint.coe_injective.comp hfinj,
    OnePoint.continuous_coe.continuousAt.tendsto.comp hftend⟩⟩

/-- Countable tightness passes from `OnePoint X` to `X`. -/
theorem onePoint_countableTightness_reflection [CountablyTightSpace (OnePoint X)] :
    CountablyTightSpace X :=
  countablyTightSpace_of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding

/-- Radiality passes from `OnePoint X` to `X`. -/
theorem onePoint_radial_reflection [RadialSpace (OnePoint X)] :
    RadialSpace X :=
  radialSpace_of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding

/-- The Fréchet–Urysohn property passes from `OnePoint X` to `X`. -/
theorem onePoint_frechetUrysohn_reflection [FrechetUrysohnSpace (OnePoint X)] :
    FrechetUrysohnSpace X :=
  OnePoint.isOpenEmbedding_coe.isInducing.frechetUrysohnSpace

/-- Sequentiality passes from `OnePoint X` to `X` (as an open subspace). -/
theorem onePoint_sequential_reflection [SequentialSpace (OnePoint X)] :
    SequentialSpace X := ⟨fun F hFseq ↦ by
  let F' : Set (OnePoint X) := insert ∞ (((↑) : X → OnePoint X) '' F)
  have hF'closed : IsClosed F' := by
    refine IsSeqClosed.isClosed fun u z hu huz ↦ ?_
    cases z with
    | infty => exact mem_insert _ _
    | coe x =>
      have hopen : IsOpen (range ((↑) : X → OnePoint X)) :=
        OnePoint.isOpenEmbedding_coe.isOpen_range
      obtain ⟨N, hN⟩ :=
        eventually_atTop.1 (huz.eventually (hopen.mem_nhds ⟨x, rfl⟩))
      have hmem : ∀ k : ℕ, ∃ a ∈ F, u (k + N) = (a : OnePoint X) := by
        intro k
        obtain ⟨a, ha⟩ := hN (k + N) (Nat.le_add_left N k)
        rcases hu (k + N) with hinf | ⟨b, hbF, hb⟩
        · exact False.elim (OnePoint.coe_ne_infty a (ha.trans hinf))
        · exact ⟨b, hbF, hb.symm⟩
      choose v hvF hveq using hmem
      have hvtend : Tendsto v atTop (𝓝 x) := by
        rw [OnePoint.isOpenEmbedding_coe.isInducing.tendsto_nhds_iff]
        have hcomp : ((↑) : X → OnePoint X) ∘ v = fun k ↦ u (k + N) :=
          funext fun k ↦ (hveq k).symm
        rw [hcomp]
        exact huz.comp (tendsto_add_atTop_nat N)
      exact mem_insert_of_mem _ ⟨x, hFseq hvF hvtend, rfl⟩
  have hpre : ((↑) : X → OnePoint X) ⁻¹' F' = F := by
    ext x
    simp [F']
  rw [← hpre]
  exact hF'closed.preimage OnePoint.continuous_coe⟩

/-- Hereditary paracompactness passes from `OnePoint X` to `X`. -/
theorem onePoint_hereditarilyParacompact_reflection
    [HereditarilyParacompactSpace (OnePoint X)] :
    HereditarilyParacompactSpace X :=
  hereditarilyParacompactSpace_of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding

end OnePointTransfers

end TopologyByExample.CompactHausdorff

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CorsonCompactGroups
section _Consolidated_002

/-!
# Corson compact groups have weight and cardinality at most the continuum

A Corson compact space admitting a compatible topological group structure satisfies the countable
chain condition, since it carries a Haar measure. It is also Fréchet–Urysohn, hence countably
tight, and a compact Hausdorff countably tight space with the countable chain condition has
weight at most `𝔠`. A Corson compact space of weight at most `𝔠` has at most `𝔠` points.

## Main results

* `TopologyByExample.CorsonCompactGroups.weightAtMostContinuum`: a Corson compact space admitting
  a topological group structure has weight at most `𝔠`.
* `TopologyByExample.CorsonCompactGroups.mk_le_continuum`: such a space has at most `𝔠` points.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.CorsonCompactGroups

open CompactHausdorff

universe u

variable {X : Type u} [TopologicalSpace X] [AdmitsTopologicalGroupStructure X]
  [CorsonCompactSpace X]

/-- A Corson compact space admitting a topological group structure has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum X := by
  have := corsonCompact_compact (X := X)
  have := corsonCompact_t2 (X := X)
  have := corsonCompact_frechetUrysohn (X := X)
  have := sequential_countablyTight (X := X)
  exact compact_t2_countablyTight_ccc_weightAtMostContinuum compact_admitsGroup_implies_ccc

/-- A Corson compact space admitting a topological group structure has at most `𝔠` points. -/
theorem mk_le_continuum : Cardinal.mk X ≤ Cardinal.continuum := by
  have := weightAtMostContinuum (X := X)
  exact corsonCompact_weightAtMostContinuum_cardAtMostContinuum

end TopologyByExample.CorsonCompactGroups

end

end _Consolidated_002
