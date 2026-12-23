/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WedgeOfCopies
import TopologyByExample.Operators.CoreProductTransfers
import TopologyByExample.Operators.SeparableProduct
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.CountableProduct
import TopologyByExample.Theorems.LocallyCompactCategory
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.ProductFactors
import TopologyByExample.Theorems.SparseTwin006
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqDiscreteTransfers
import TopologyByExample.Theorems.LevelConeTransfers

/-!
# Properties of wedges of copies

The transfer theorems for the operator `WedgeOfCopies`, in terms of the two arguments.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

namespace Copies

variable {X L : Type*} [TopologicalSpace X] [TopologicalSpace L] {x₀ : X}

theorem completelyRegularSpace [T1Space X] [CompletelyRegularSpace X] [CompletelyRegularSpace L] :
    CompletelyRegularSpace (Copies {x₀} L) := by
  refine completelyRegularSpace_iff_isOpen.2 fun z U hU hzU ↦ ?_
  rcases vertex_or z with hz | ⟨p, rfl⟩
  · obtain ⟨V, hV, hVU⟩ := (mem_nhds_vertex hz).1 (hU.mem_nhds hzU)
    obtain ⟨f, hf, hf0, hf1⟩ := CompletelyRegularSpace.completely_regular_isOpen (proj x₀ z)
      (interior V) isOpen_interior (by
        have : x₀ ∈ interior V := mem_interior_iff_mem_nhds.2 hV
        exact (congrArg (· ∈ interior V) hz).mpr this)
    exact ⟨f ∘ proj x₀, hf.comp continuous_proj, hf0, fun w hw ↦
      hf1 fun h ↦ hw (hVU (interior_subset (s := V) h))⟩
  · obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.1
      ((continuous_mk {x₀}).continuousAt (x := p.val) (hU.mem_nhds hzU))
    obtain ⟨f, hf, hf0, hf1⟩ := CompletelyRegularSpace.completely_regular_isOpen p.val.1
      (interior A ∩ {x₀}ᶜ) (isOpen_interior.inter isOpen_compl_singleton)
      ⟨mem_interior_iff_mem_nhds.2 hA, p.property⟩
    obtain ⟨g, hg, hg0, hg1⟩ := CompletelyRegularSpace.completely_regular_isOpen p.val.2
      (interior B) isOpen_interior (mem_interior_iff_mem_nhds.2 hB)
    have hfx : f x₀ = 1 := hf1 fun h ↦ h.2 rfl
    obtain ⟨F, hF, h⟩ := continuous_mul (x₀ := x₀) (f := fun x ↦ 1 - (f x : ℝ))
      (g := fun l ↦ 1 - (g l : ℝ)) (by fun_prop) (by fun_prop) (by simp [hfx]) fun l ↦ by
        rw [abs_of_nonneg (by linarith [(g l).property.2])]
        linarith [(g l).property.1]
    have hr (q : X × L) : 1 - F (mk _ q) ∈ Icc (0 : ℝ) 1 := by
      rw [h]
      have h1 := (f q.1).property
      have h2 := (g q.2).property
      constructor <;> nlinarith [h1.1, h1.2, h2.1, h2.2]
    refine ⟨fun w ↦ ⟨1 - F w, by obtain ⟨q, rfl⟩ := mk_surjective _ w; exact hr q⟩,
      by fun_prop, ?_, fun w hw ↦ ?_⟩
    · refine Subtype.ext ?_
      change 1 - F (mk _ p.val) = 0
      rw [h]
      simp [hf0, hg0]
    · obtain ⟨q, rfl⟩ := mk_surjective _ w
      refine Subtype.ext ?_
      change 1 - F (mk _ q) = 1
      rw [h]
      by_cases hq : q.1 ∈ interior A ∩ {x₀}ᶜ
      · have : q.2 ∉ interior B := fun h' ↦
          hw (hAB ⟨interior_subset hq.1, interior_subset h'⟩)
        simp [hg1 this]
      · simp [hf1 hq]

/-- If the wedge is semiregular and Hausdorff, then so is the space that is copied. -/
theorem semiregularSpace_left [T2Space X] [Nonempty L]
    [hW : SemiregularSpace (Copies {x₀} L)] : SemiregularSpace X := by
  refine .of_nhds fun x A hA ↦ ?_
  let l := Classical.arbitrary L
  obtain ⟨O, hO, hxO, hOA⟩ := hW.isTopologicalBasis.mem_nhds_iff.1
    (continuous_proj.continuousAt (x := slice x₀ l x) hA)
  have hOo : IsOpen O := hO ▸ isOpen_interior
  have key (y : X) (hy : slice x₀ l y ∈ O) : y ∈ A := hOA hy
  by_cases hx : x = x₀
  · obtain ⟨V, hV, hVO⟩ := (mem_nhds_vertex (z := slice x₀ l x) hx).1 (hOo.mem_nhds hxO)
    refine ⟨V, hx ▸ hV, fun y hy ↦ key y ?_⟩
    rw [← hO]
    refine interior_maximal ?_ (isOpen_interior.preimage continuous_proj) hy
    refine Subset.trans (preimage_mono interior_subset) ?_
    rw [isOpenMap_proj.preimage_closure_eq_closure_preimage continuous_proj]
    exact closure_mono hVO
  · obtain ⟨S, hS, T, hT, hST⟩ := mem_nhds_prod_iff.1
      ((continuous_mk {x₀}).continuousAt (x := (x, l)) (hOo.mem_nhds hxO))
    obtain ⟨A₁, B₁, hA₁, hB₁, hxA, hxB, hd⟩ := t2_separation hx
    have hSo : IsOpen (interior S ∩ A₁) := isOpen_interior.inter hA₁
    refine ⟨interior S ∩ A₁, hSo.mem_nhds ⟨mem_interior_iff_mem_nhds.2 hS, hxA⟩,
      fun y hy ↦ key y ?_⟩
    have hy₀ : y ≠ x₀ := by
      rintro rfl
      exact Set.disjoint_left.1 (hd.closure_left hB₁)
        (closure_mono inter_subset_right (interior_subset hy)) hxB
    have hsub : mk {x₀} '' closure ((interior S ∩ A₁) ×ˢ interior T) ⊆ closure O :=
      (image_closure_subset_closure_image (continuous_mk _)).trans
        (closure_mono (image_subset_iff.2 fun q hq ↦
          hST ⟨interior_subset hq.1.1, interior_subset hq.2⟩))
    rw [closure_prod_eq] at hsub
    rw [← hO]
    refine mem_interior_iff_mem_nhds.2 (mem_of_superset (image_mem_nhds (p := (y, l)) hy₀
      (prod_mem_nhds (isOpen_interior.mem_nhds hy) (interior_mem_nhds.2 hT))) ?_)
    exact (image_mono (Set.prod_mono interior_subset subset_closure)).trans hsub

theorem semiregularSpace_right [T2Space X] [Nontrivial X] [Nonempty L]
    [hW : SemiregularSpace (Copies {x₀} L)] : SemiregularSpace L := by
  have : SemiregularSpace (Off x₀ L) := .of_isOpenEmbedding isOpenEmbedding_of
  have : SemiregularSpace ({x : X // x ≠ x₀} × L) :=
    .of_isOpenEmbedding (offHomeomorph x₀ L).symm.isOpenEmbedding
  have : Nonempty {x : X // x ≠ x₀} := ⟨⟨_, (exists_ne x₀).choose_spec⟩⟩
  exact (CoreProductTransfers.semiregularSpace_prod_iff.1 ‹_›).2

end Copies

namespace WedgeOfCopies

universe u v

variable {X : Type u} {L : Type v} [TopologicalSpace X] [TopologicalSpace L]

/-! ### Separation -/

theorem t2Space_iff [Nontrivial X] [Nonempty L] [T1Space X] :
    T2Space (WedgeOfCopies X L) ↔ T2Space X ∧ T2Space L := by
  unfold WedgeOfCopies
  rw [base_eq]
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have h1 := Copies.isEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)
  have h2 := Copies.isClosedEmbedding_fibre (L := L) hx
  refine ⟨fun _ ↦ ⟨h1.t2Space,
    h2.isEmbedding.t2Space⟩, fun ⟨_, _⟩ ↦ Copies.t2Space⟩

theorem t25Space_iff [Nontrivial X] [Nonempty L] [T1Space X] :
    T25Space (WedgeOfCopies X L) ↔ T25Space X ∧ T25Space L := by
  unfold WedgeOfCopies
  rw [base_eq]
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have h1 := Copies.isEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)
  have h2 := Copies.isClosedEmbedding_fibre (L := L) hx
  refine ⟨fun _ ↦ ⟨h1.t25Space,
    h2.isEmbedding.t25Space⟩, fun ⟨_, _⟩ ↦ Copies.t25Space⟩

theorem functionallyHausdorffSpace_iff [Nontrivial X] [Nonempty L] [T1Space X] :
    FunctionallyHausdorffSpace (WedgeOfCopies X L) ↔
      FunctionallyHausdorffSpace X ∧ FunctionallyHausdorffSpace L := by
  unfold WedgeOfCopies
  rw [base_eq]
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have h1 := Copies.isEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)
  have h2 := Copies.isClosedEmbedding_fibre (L := L) hx
  exact ⟨fun _ ↦ ⟨.of_injective_continuous h1.injective h1.continuous,
    .of_injective_continuous h2.injective h2.continuous⟩,
    fun ⟨_, _⟩ ↦ Copies.functionallyHausdorffSpace⟩

theorem regularSpace_iff [Nontrivial X] [Nonempty L] [T1Space X] :
    RegularSpace (WedgeOfCopies X L) ↔ RegularSpace X ∧ RegularSpace L := by
  unfold WedgeOfCopies
  rw [base_eq]
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have h1 := Copies.isEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)
  have h2 := Copies.isClosedEmbedding_fibre (L := L) hx
  refine ⟨fun _ ↦ ⟨h1.isInducing.regularSpace,
    h2.isInducing.regularSpace⟩, fun ⟨_, _⟩ ↦ Copies.regularSpace⟩

theorem completelyRegularSpace_iff [Nontrivial X] [Nonempty L] [T1Space X] :
    CompletelyRegularSpace (WedgeOfCopies X L) ↔
      CompletelyRegularSpace X ∧ CompletelyRegularSpace L := by
  unfold WedgeOfCopies
  rw [base_eq]
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have h1 := Copies.isEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)
  have h2 := Copies.isClosedEmbedding_fibre (L := L) hx
  exact ⟨fun _ ↦
    ⟨h1.isInducing.completelyRegularSpace,
      h2.isInducing.completelyRegularSpace⟩,
    fun ⟨_, _⟩ ↦ Copies.completelyRegularSpace⟩

theorem semiregularSpace_iff [Nontrivial X] [Nonempty L] [T2Space X] :
    SemiregularSpace (WedgeOfCopies X L) ↔ SemiregularSpace X ∧ SemiregularSpace L := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact ⟨fun _ ↦ ⟨Copies.semiregularSpace_left (x₀ := basePoint X) (L := L),
    Copies.semiregularSpace_right (x₀ := basePoint X)⟩, fun ⟨_, _⟩ ↦ Copies.semiregularSpace⟩

/-! ### Connectedness and paths -/

theorem preconnectedSpace_iff [Nonempty X] [Nonempty L] :
    PreconnectedSpace (WedgeOfCopies X L) ↔ PreconnectedSpace X := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.preconnectedSpace_iff

theorem pathPreconnectedSpace_iff [Nonempty X] [Nonempty L] :
    PathPreconnectedSpace (WedgeOfCopies X L) ↔ PathPreconnectedSpace X := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.pathPreconnectedSpace_iff

theorem stronglyConnectedSpace_iff [Nonempty X] [Nonempty L] :
    StronglyConnectedSpace (WedgeOfCopies X L) ↔ StronglyConnectedSpace X := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.stronglyConnectedSpace_iff

theorem locallyConnectedSpace_iff [Nontrivial X] [Nonempty L] [T1Space X] :
    LocallyConnectedSpace (WedgeOfCopies X L) ↔
      LocallyConnectedSpace X ∧ LocallyConnectedSpace L := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.locallyConnectedSpace_iff

theorem locallyPathConnectedSpace_iff [Nontrivial X] [Nonempty L] [T1Space X] :
    LocallyPathConnectedSpace (WedgeOfCopies X L) ↔
      LocallyPathConnectedSpace X ∧ LocallyPathConnectedSpace L := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.locallyPathConnectedSpace_iff

theorem totallyPathDisconnectedSpace_iff [Nontrivial X] [Nonempty L] [T1Space X] :
    TotallyPathDisconnectedSpace (WedgeOfCopies X L) ↔
      TotallyPathDisconnectedSpace X ∧ TotallyPathDisconnectedSpace L := by
  unfold WedgeOfCopies
  rw [base_eq]
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have h1 := Copies.isEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)
  have h2 := Copies.isClosedEmbedding_fibre (L := L) hx
  exact ⟨fun _ ↦ ⟨.of_injective h1.injective h1.continuous,
    .of_injective h2.injective h2.continuous⟩, fun ⟨_, _⟩ ↦ Copies.totallyPathDisconnectedSpace⟩

/-! ### Countability -/

theorem firstCountableTopology_iff [Nontrivial X] [Nonempty L] [T1Space X] :
    FirstCountableTopology (WedgeOfCopies X L) ↔
      FirstCountableTopology X ∧ FirstCountableTopology L := by
  unfold WedgeOfCopies
  rw [base_eq]
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have h1 := Copies.isEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)
  have h2 := Copies.isClosedEmbedding_fibre (L := L) hx
  exact ⟨fun _ ↦
    ⟨h1.isInducing.firstCountableTopology,
      h2.isInducing.firstCountableTopology⟩,
    fun ⟨_, _⟩ ↦ Copies.firstCountableTopology⟩

theorem secondCountableTopology_iff [Nontrivial X] [Nonempty L] [T1Space X] :
    SecondCountableTopology (WedgeOfCopies X L) ↔
      SecondCountableTopology X ∧ SecondCountableTopology L := by
  unfold WedgeOfCopies
  rw [base_eq]
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have h1 := Copies.isEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)
  have h2 := Copies.isClosedEmbedding_fibre (L := L) hx
  exact ⟨fun _ ↦
    ⟨h1.isInducing.secondCountableTopology,
      h2.isInducing.secondCountableTopology⟩,
    fun ⟨_, _⟩ ↦ Copies.secondCountableTopology⟩

theorem separableSpace_iff [Nontrivial X] [Nonempty L] [T1Space X] :
    SeparableSpace (WedgeOfCopies X L) ↔ SeparableSpace X ∧ SeparableSpace L := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.separableSpace_iff

theorem sigmaLocallyFiniteBase_factors [Nontrivial X] [Nonempty L] [T1Space X]
    [SigmaLocallyFiniteBase (WedgeOfCopies X L)] :
    SigmaLocallyFiniteBase X ∧ SigmaLocallyFiniteBase L := by
  revert ‹SigmaLocallyFiniteBase _›
  unfold WedgeOfCopies
  rw [base_eq]
  intro _
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have h1 := Copies.isEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)
  have h2 := Copies.isClosedEmbedding_fibre (L := L) hx
  exact ⟨sigmaLocallyFiniteBase_of_isInducing
      h1.isInducing,
    sigmaLocallyFiniteBase_of_isInducing h2.isInducing⟩

/-- A family of pairwise disjoint nonempty open sets is countable. -/
abbrev Ccc (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

theorem ccc_factors [Nontrivial X] [Nonempty L] [T1Space X] (h : Ccc (WedgeOfCopies X L)) :
    Ccc X ∧ Ccc L := by
  revert h
  unfold WedgeOfCopies
  rw [base_eq]
  refine fun h ↦ ⟨Copies.ccc_image Copies.continuous_proj Copies.proj_surjective h,
    Copies.ccc_image (Copies.continuous_index (x₀ := basePoint X)) Copies.index_surjective
      fun S hS hd ↦ ?_⟩
  refine countable_of_injective_of_countable_image (f := image Copies.of)
    (Copies.of_injective.image_injective.injOn) (h _ ?_ ?_)
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨Copies.isOpenEmbedding_of.isOpenMap _ (hS s hs).1, (hS s hs).2.image _⟩
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hst
    exact (disjoint_image_iff Copies.of_injective).2 (hd hs ht fun h ↦ hst (h ▸ rfl))

theorem ccc_of_separableSpace_right [Nonempty X] [SeparableSpace L] (h : Ccc X) :
    Ccc (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.ccc_image (Copies.continuous_mk _) (Copies.mk_surjective _)
    (ccc_prod_of_separable_right h)

theorem ccc_of_separableSpace_left [Nonempty X] [SeparableSpace X] (h : Ccc L) :
    Ccc (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  have h1 : Ccc (X × L) := Copies.ccc_image continuous_swap Prod.swap_surjective
    (ccc_prod_of_separable_right (X := L) (Y := X) h)
  exact Copies.ccc_image (Copies.continuous_mk _) (Copies.mk_surjective _) h1

/-! ### Sequences and tightness -/

theorem countablyTightSpace_factors [Nontrivial X] [Nonempty L] [T1Space X]
    [CountablyTightSpace (WedgeOfCopies X L)] :
    CountablyTightSpace X ∧ CountablyTightSpace L := by
  revert ‹CountablyTightSpace _›
  unfold WedgeOfCopies
  rw [base_eq]
  intro _
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have h1 := Copies.isEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)
  have h2 := Copies.isClosedEmbedding_fibre (L := L) hx
  exact ⟨Copies.countablyTightSpace_of_isInducing
      h1.isInducing,
    Copies.countablyTightSpace_of_isInducing h2.isInducing⟩

theorem countablyTightSpace_of_firstCountable_right [Nonempty X] [T1Space X]
    [CountablyTightSpace X] [FirstCountableTopology L] :
    CountablyTightSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.countablyTightSpace

theorem countablyTightSpace_of_firstCountable_left [Nonempty X] [T1Space X]
    [FirstCountableTopology X] [CountablyTightSpace L] :
    CountablyTightSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.countablyTightSpace'

theorem frechetUrysohnSpace_factors [Nontrivial X] [Nonempty L] [T1Space X]
    [FrechetUrysohnSpace (WedgeOfCopies X L)] :
    FrechetUrysohnSpace X ∧ FrechetUrysohnSpace L := by
  revert ‹FrechetUrysohnSpace _›
  unfold WedgeOfCopies
  rw [base_eq]
  intro _
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have h1 := Copies.isEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)
  have h2 := Copies.isClosedEmbedding_fibre (L := L) hx
  exact ⟨h1.isInducing.frechetUrysohnSpace,
    h2.isInducing.frechetUrysohnSpace⟩

/-- Sequential spaces have sequential closed subspaces. -/
theorem _root_.Topology.IsClosedEmbedding.sequentialSpace_domain {Y Z : Type*}
    [TopologicalSpace Y] [TopologicalSpace Z] [SequentialSpace Z] {f : Y → Z}
    (he : IsClosedEmbedding f) : SequentialSpace Y := by
  refine ⟨fun s hs ↦ he.isClosed_iff_image_isClosed.2 (IsSeqClosed.isClosed ?_)⟩
  intro u z hu hz
  choose v hv hvu using hu
  obtain ⟨x, rfl⟩ : z ∈ range f :=
    he.isClosed_range.mem_of_tendsto hz (.of_forall fun n ↦ ⟨v n, hvu n⟩)
  refine mem_image_of_mem _ (hs hv (he.isInducing.tendsto_nhds_iff.2 ?_))
  exact hz.congr fun n ↦ (hvu n).symm

theorem sequentialSpace_factors [Nontrivial X] [Nonempty L] [T1Space X] [T1Space L]
    [SequentialSpace (WedgeOfCopies X L)] : SequentialSpace X ∧ SequentialSpace L := by
  revert ‹SequentialSpace _›
  unfold WedgeOfCopies
  rw [base_eq]
  intro _
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have h1 := Copies.isClosedEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)
  have h2 := Copies.isClosedEmbedding_fibre (L := L) hx
  exact ⟨h1.sequentialSpace_domain,
    h2.sequentialSpace_domain⟩

theorem sequentiallyDiscreteSpace_iff [Nontrivial X] [Nonempty L] [T1Space X] :
    SequentiallyDiscreteSpace (WedgeOfCopies X L) ↔
      SequentiallyDiscreteSpace X ∧ SequentiallyDiscreteSpace L := by
  unfold WedgeOfCopies
  rw [base_eq]
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  exact ⟨fun _ ↦ ⟨sequentiallyDiscreteSpace_of_isEmbedding
      (Copies.isEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)),
    sequentiallyDiscreteSpace_of_isEmbedding (Copies.isClosedEmbedding_fibre hx).isEmbedding⟩,
    fun ⟨_, _⟩ ↦ Copies.sequentiallyDiscreteSpace⟩

theorem anticompactSpace_iff [Nontrivial X] [Nonempty L] [T1Space X] :
    AnticompactSpace (WedgeOfCopies X L) ↔ AnticompactSpace X ∧ AnticompactSpace L := by
  unfold WedgeOfCopies
  rw [base_eq]
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have h1 := Copies.isEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)
  have h2 := Copies.isClosedEmbedding_fibre (L := L) hx
  exact ⟨fun _ ↦ ⟨Copies.anticompactSpace_of_injective h1.continuous h1.injective,
    Copies.anticompactSpace_of_injective h2.continuous h2.injective⟩,
    fun ⟨_, _⟩ ↦ Copies.anticompactSpace⟩

/-! ### Compactness and covering properties -/

section Closed

variable [Nontrivial X] [Nonempty L] [T1Space X] [T1Space L]

/-- The wedge contains closed copies of both spaces. -/
theorem exists_isClosedEmbedding : (∃ f : X → WedgeOfCopies X L, IsClosedEmbedding f) ∧
    ∃ f : L → WedgeOfCopies X L, IsClosedEmbedding f := by
  unfold WedgeOfCopies
  rw [base_eq]
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  exact ⟨⟨_, Copies.isClosedEmbedding_slice (x₀ := basePoint X) (Classical.arbitrary L)⟩,
    ⟨_, Copies.isClosedEmbedding_fibre hx⟩⟩

theorem compactSpace_iff : CompactSpace (WedgeOfCopies X L) ↔ CompactSpace X ∧ CompactSpace L := by
  refine ⟨fun _ ↦ ?_, fun ⟨_, _⟩ ↦ ?_⟩
  · obtain ⟨⟨f, hf⟩, g, hg⟩ := exists_isClosedEmbedding (X := X) (L := L)
    exact ⟨hf.compactSpace, hg.compactSpace⟩
  · unfold WedgeOfCopies
    rw [base_eq]
    exact Copies.compactSpace

theorem seqCompactSpace_iff :
    SeqCompactSpace (WedgeOfCopies X L) ↔ SeqCompactSpace X ∧ SeqCompactSpace L := by
  refine ⟨fun _ ↦ ?_, fun ⟨_, _⟩ ↦ ?_⟩
  · obtain ⟨⟨f, hf⟩, g, hg⟩ := exists_isClosedEmbedding (X := X) (L := L)
    exact ⟨hf.seqCompactSpace, hg.seqCompactSpace⟩
  · unfold WedgeOfCopies
    rw [base_eq]
    exact Copies.seqCompactSpace

theorem countablyCompactSpace_factors [CountablyCompactSpace (WedgeOfCopies X L)] :
    CountablyCompactSpace X ∧ CountablyCompactSpace L := by
  obtain ⟨⟨f, hf⟩, g, hg⟩ := exists_isClosedEmbedding (X := X) (L := L)
  exact ⟨hf.countablyCompactSpace, hg.countablyCompactSpace⟩

theorem lindelofSpace_factors [LindelofSpace (WedgeOfCopies X L)] :
    LindelofSpace X ∧ LindelofSpace L := by
  obtain ⟨⟨f, hf⟩, g, hg⟩ := exists_isClosedEmbedding (X := X) (L := L)
  exact ⟨hf.LindelofSpace, hg.LindelofSpace⟩

theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (WedgeOfCopies X L) ↔ SigmaCompactSpace X ∧ SigmaCompactSpace L := by
  refine ⟨fun _ ↦ ?_, fun ⟨_, _⟩ ↦ ?_⟩
  · obtain ⟨⟨f, hf⟩, g, hg⟩ := exists_isClosedEmbedding (X := X) (L := L)
    exact ⟨hf.sigmaCompactSpace, hg.sigmaCompactSpace⟩
  · unfold WedgeOfCopies
    rw [base_eq]
    exact Copies.sigmaCompactSpace_of_prod

theorem metacompactSpace_factors [MetacompactSpace (WedgeOfCopies X L)] :
    MetacompactSpace X ∧ MetacompactSpace L := by
  obtain ⟨⟨f, hf⟩, g, hg⟩ := exists_isClosedEmbedding (X := X) (L := L)
  exact ⟨hf.metacompactSpace, hg.metacompactSpace⟩

theorem countablyMetacompactSpace_factors [CountablyMetacompactSpace (WedgeOfCopies X L)] :
    CountablyMetacompactSpace X ∧ CountablyMetacompactSpace L := by
  obtain ⟨⟨f, hf⟩, g, hg⟩ := exists_isClosedEmbedding (X := X) (L := L)
  exact ⟨hf.countablyMetacompactSpace, hg.countablyMetacompactSpace⟩

theorem countablyParacompactSpace_factors [CountablyParacompactSpace (WedgeOfCopies X L)] :
    CountablyParacompactSpace X ∧ CountablyParacompactSpace L := by
  obtain ⟨⟨f, hf⟩, g, hg⟩ := exists_isClosedEmbedding (X := X) (L := L)
  exact ⟨hf.countablyParacompactSpace, hg.countablyParacompactSpace⟩

end Closed

section Covering

variable [Nonempty X] [T1Space X]

omit [T1Space X] in
theorem countablyCompactSpace_of_compact_right [CountablyCompactSpace X] [CompactSpace L] :
    CountablyCompactSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  have : CountablyCompactSpace (X × L) :=
    countablyCompactSpace_prod_of_compact_right
  exact Copies.countablyCompactSpace_of_prod

omit [T1Space X] in
theorem countablyCompactSpace_of_compact_left [CompactSpace X] [CountablyCompactSpace L] :
    CountablyCompactSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  have : CountablyCompactSpace (X × L) :=
    countablyCompactSpace_prod_of_compact_left
  exact Copies.countablyCompactSpace_of_prod

omit [Nonempty X] [T1Space X] in
/-- The product of a countably compact space and a sequentially compact space is countably
compact. -/
theorem countablyCompactSpace_prod_seqCompact [hX : CountablyCompactSpace X] [SeqCompactSpace L] :
    CountablyCompactSpace (X × L) := by
  refine isCountablyCompact_univ_iff.1 (isCountablyCompact_iff_seq_clusterPt.2 fun p _ ↦ ?_)
  obtain ⟨b, φ, hφ, hb⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ (p n).2
  obtain ⟨a, -, ha⟩ := isCountablyCompact_iff_seq_clusterPt.1 hX.isCountablyCompact_univ
    (fun n ↦ (p (φ n)).1) (.of_forall fun _ ↦ mem_univ _)
  refine ⟨(a, b), mem_univ _, mapClusterPt_iff_frequently.2 fun N hN ↦ ?_⟩
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.1 hN
  have := (mapClusterPt_iff_frequently.1 ha A hA).and_eventually (hb hB)
  exact hφ.tendsto_atTop.frequently (this.mono fun n hn ↦ hAB ⟨hn.1, hn.2⟩)

omit [T1Space X] in
theorem countablyCompactSpace_of_seqCompact_right [CountablyCompactSpace X] [SeqCompactSpace L] :
    CountablyCompactSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  have : CountablyCompactSpace (X × L) := countablyCompactSpace_prod_seqCompact
  exact Copies.countablyCompactSpace_of_prod

omit [T1Space X] in
theorem countablyCompactSpace_of_seqCompact_left [SeqCompactSpace X] [CountablyCompactSpace L] :
    CountablyCompactSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  have : CountablyCompactSpace (L × X) := countablyCompactSpace_prod_seqCompact
  have : CountablyCompactSpace (X × L) :=
    (Homeomorph.prodComm X L).isClosedEmbedding.countablyCompactSpace
  exact Copies.countablyCompactSpace_of_prod

omit [T1Space X] in
theorem lindelofSpace_of_sigmaCompact_right [LindelofSpace X] [SigmaCompactSpace L] :
    LindelofSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  have : LindelofSpace (X × L) := Dimension.lindelofSpace_prod_of_sigmaCompactSpace
  exact Copies.lindelofSpace_of_prod

omit [T1Space X] in
theorem lindelofSpace_of_sigmaCompact_left [SigmaCompactSpace X] [LindelofSpace L] :
    LindelofSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  have : LindelofSpace (L × X) := Dimension.lindelofSpace_prod_of_sigmaCompactSpace
  have : LindelofSpace (X × L) := (Homeomorph.prodComm X L).isClosedEmbedding.LindelofSpace
  exact Copies.lindelofSpace_of_prod

theorem metacompactSpace_of_countable_right [Nonempty L] [T1Space L] [MetacompactSpace X]
    [Countable L] : MetacompactSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.metacompactSpace_of_countable_index

theorem metacompactSpace_of_countable_left [Nonempty L] [Countable X] [MetacompactSpace L] :
    MetacompactSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.metacompactSpace_of_countable

theorem metacompactSpace_of_compact_right [Nonempty L] [MetacompactSpace X] [CompactSpace L] :
    MetacompactSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.metacompactSpace_of_compactSpace_index

theorem metacompactSpace_of_compact_left [Nonempty L] [CompactSpace X] [MetacompactSpace L] :
    MetacompactSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.metacompactSpace_of_compactSpace

theorem countablyMetacompactSpace_of_countable_right [Nonempty L] [T1Space L]
    [CountablyMetacompactSpace X] [Countable L] :
    CountablyMetacompactSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.countablyMetacompactSpace_of_countable_index

theorem countablyMetacompactSpace_of_countable_left [Nonempty L] [Countable X]
    [CountablyMetacompactSpace L] : CountablyMetacompactSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.countablyMetacompactSpace_of_countable

end Covering

/-! ### Category -/

section Category

variable [T1Space X] [PreconnectedSpace X] [Nontrivial X] [Nonempty L]

theorem isMeagre_or (h : IsMeagre (univ : Set X) ∨ IsMeagre (univ : Set L)) :
    IsMeagre (univ : Set (WedgeOfCopies X L)) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact h.elim Copies.isMeagre_univ_of_left Copies.isMeagre_univ_of_right

omit [Nonempty L] in
theorem not_isMeagre_of_secondCountable_right [SecondCountableTopology L]
    (hX : ¬IsMeagre (univ : Set X)) (hL : ¬IsMeagre (univ : Set L)) :
    ¬IsMeagre (univ : Set (WedgeOfCopies X L)) := by
  unfold WedgeOfCopies
  rw [base_eq]
  have : CountablePiWeight L := .of_second
  exact fun h ↦ (ProductFactors.meagre_or_meagre (Copies.isMeagre_prod h)).elim hX hL

omit [T1Space X] [PreconnectedSpace X] [Nontrivial X] [Nonempty L] in
theorem isMeagre_swap (h : IsMeagre (univ : Set (X × L))) : IsMeagre (univ : Set (L × X)) :=
  h.preimage_of_isOpenMap (f := Prod.swap) continuous_swap
    (Homeomorph.prodComm L X).isOpenMap

omit [Nonempty L] in
theorem not_isMeagre_of_secondCountable_left [SecondCountableTopology X]
    (hX : ¬IsMeagre (univ : Set X)) (hL : ¬IsMeagre (univ : Set L)) :
    ¬IsMeagre (univ : Set (WedgeOfCopies X L)) := by
  unfold WedgeOfCopies
  rw [base_eq]
  have : CountablePiWeight X := .of_second
  exact fun h ↦ (ProductFactors.meagre_or_meagre
    (isMeagre_swap (Copies.isMeagre_prod h))).elim hL hX

theorem not_isMeagre_of_locallyCompact_right [T2Space L] [LocallyCompactSpace L]
    (hX : ¬IsMeagre (univ : Set X)) : ¬IsMeagre (univ : Set (WedgeOfCopies X L)) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact fun h ↦ not_isMeagre_univ_prod_of_locallyCompact_right hX (Copies.isMeagre_prod h)

omit [Nonempty L] in
theorem not_isMeagre_of_locallyCompact_left [T2Space X] [LocallyCompactSpace X]
    (hL : ¬IsMeagre (univ : Set L)) : ¬IsMeagre (univ : Set (WedgeOfCopies X L)) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact fun h ↦ not_isMeagre_univ_prod_of_locallyCompact_left hL (Copies.isMeagre_prod h)

end Category

/-! ### Connected subsets -/

section Dispersion

variable [Nonempty L]

theorem biconnectedSpace_left [Nonempty X] [BiconnectedSpace (WedgeOfCopies X L)] :
    BiconnectedSpace X := by
  revert ‹BiconnectedSpace (WedgeOfCopies X L)›
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.biconnectedSpace_left (x₀ := basePoint X) (L := L)

theorem totallyDisconnectedSpace_right [T1Space X] [Nontrivial X]
    [hW : BiconnectedSpace (WedgeOfCopies X L)] : TotallyDisconnectedSpace L := by
  have : PreconnectedSpace X := preconnectedSpace_iff.1 hW.toPreconnectedSpace
  revert hW
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.totallyDisconnectedSpace_right (x₀ := basePoint X)

theorem hasDispersionPoint_iff [T1Space X] [Nontrivial X] :
    HasDispersionPoint (WedgeOfCopies X L) ↔
      HasDispersionPoint X ∧ TotallyDisconnectedSpace L := by
  refine ⟨fun _ ↦ ⟨?_, totallyDisconnectedSpace_right (X := X)⟩, fun ⟨hX, _⟩ ↦ ?_⟩
  · revert ‹HasDispersionPoint (WedgeOfCopies X L)›
    unfold WedgeOfCopies
    rw [base_eq]
    intro _
    exact Copies.hasDispersionPoint_left (x₀ := basePoint X) (L := L)
  · have := hX.toPreconnectedSpace
    unfold WedgeOfCopies
    rw [base_eq]
    exact Copies.hasDispersionPoint (isTotallyDisconnected_basePoint hX.exists_point)

theorem hasCountableDispersionSet_factors [T1Space X] [Nontrivial X]
    [HasCountableDispersionSet (WedgeOfCopies X L)] :
    HasCountableDispersionSet X ∧ HasCountableDispersionSet L := by
  revert ‹HasCountableDispersionSet (WedgeOfCopies X L)›
  unfold WedgeOfCopies
  rw [base_eq]
  exact ⟨Copies.hasCountableDispersionSet_left (x₀ := basePoint X) (L := L),
    Copies.hasCountableDispersionSet_right (x₀ := basePoint X)⟩

omit [Nonempty L] in
theorem totallyDisconnectedSpace_of_uncountable [T1Space X] [Uncountable X]
    [HasCountableDispersionSet (WedgeOfCopies X L)] : TotallyDisconnectedSpace L := by
  revert ‹HasCountableDispersionSet (WedgeOfCopies X L)›
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.totallyDisconnectedSpace_of_uncountable (x₀ := basePoint X)

omit [Nonempty L] in
theorem hasDispersionPoint_of_uncountable [PreconnectedSpace X] [Nonempty X] [Uncountable L]
    [HasCountableDispersionSet (WedgeOfCopies X L)] : HasDispersionPoint X := by
  revert ‹HasCountableDispersionSet (WedgeOfCopies X L)›
  unfold WedgeOfCopies
  rw [base_eq]
  exact ⟨⟨_, Copies.isTotallyDisconnected_compl (x₀ := basePoint X) (L := L)⟩⟩

omit [Nonempty L] in
theorem hasCountableDispersionSet_of_countable_left [T1Space X] [Nonempty X] [Countable X]
    [hX : HasDispersionPoint X] [HasCountableDispersionSet L] :
    HasCountableDispersionSet (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.hasCountableDispersionSet_of_countable
    (isTotallyDisconnected_basePoint hX.exists_point)

omit [Nonempty L] in
theorem hasCountableDispersionSet_of_countable_right [T1Space X] [Nonempty X] [Countable L]
    [TotallyDisconnectedSpace L] [HasCountableDispersionSet X] :
    HasCountableDispersionSet (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  exact Copies.hasCountableDispersionSet_of_countable_index

end Dispersion

/-! ### Cardinality -/

section Cardinality

open Cardinal

variable {X L : Type u} [TopologicalSpace X]

theorem mk_le_prod (X L : Type u) [TopologicalSpace X] :
    #(WedgeOfCopies X L) ≤ #X * #L :=
  (mk_le_of_surjective (Copies.mk_surjective (base X))).trans (mk_prod X L).le |>.trans (by simp)

theorem mk_le_of_nontrivial [Nontrivial X] [Nonempty L] :
    #X ≤ #(WedgeOfCopies X L) ∧ #L ≤ #(WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  refine ⟨mk_le_of_surjective (Copies.proj_surjective (x₀ := basePoint X) (L := L)),
    mk_le_of_injective (f := Copies.fibre (basePoint X) x) fun a b h ↦ ?_⟩
  rcases Copies.mk_eq_iff.1 h with h | h
  · exact congrArg Prod.snd h
  · exact absurd h.1 hx

theorem mk_le_iff [Nontrivial X] [Nonempty L] {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    #(WedgeOfCopies X L) ≤ κ ↔ #X ≤ κ ∧ #L ≤ κ :=
  ⟨fun h ↦ ⟨mk_le_of_nontrivial.1.trans h, mk_le_of_nontrivial.2.trans h⟩, fun ⟨h, h'⟩ ↦
    (mk_le_prod X L).trans ((mul_le_mul' h h').trans (mul_eq_self hκ).le)⟩

theorem mk_lt_iff [Nontrivial X] [Nonempty L] :
    #(WedgeOfCopies X L) < 𝔠 ↔ #X < 𝔠 ∧ #L < 𝔠 :=
  ⟨fun h ↦ ⟨mk_le_of_nontrivial.1.trans_lt h, mk_le_of_nontrivial.2.trans_lt h⟩, fun ⟨h, h'⟩ ↦
    (mk_le_prod X L).trans_lt (mul_lt_of_lt aleph0_le_continuum h h')⟩

theorem countable_iff [Nontrivial X] [Nonempty L] :
    Countable (WedgeOfCopies X L) ↔ Countable X ∧ Countable L := by
  simpa only [mk_le_aleph0_iff] using mk_le_iff (X := X) (L := L) le_rfl

theorem mk_eq_continuum [Nontrivial X] [Nonempty L] (hX : #X ≤ 𝔠) (hL : #L ≤ 𝔠)
    (h : #X = 𝔠 ∨ #L = 𝔠) : #(WedgeOfCopies X L) = 𝔠 :=
  ((mk_le_iff aleph0_le_continuum).2 ⟨hX, hL⟩).antisymm
    (h.elim (fun h ↦ h ▸ mk_le_of_nontrivial.1) fun h ↦ h ▸ mk_le_of_nontrivial.2)

end Cardinality

end WedgeOfCopies

end TopologyByExample
