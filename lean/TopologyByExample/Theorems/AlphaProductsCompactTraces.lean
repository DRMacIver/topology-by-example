/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCompactLimits
public import TopologyByExample.Theorems.K3Pairs
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers

/-!
# Sequentiality of products passing compact tests

Under the indicated separation assumptions, each compact test maps
into a product of closed compact regular subspaces of the factors.
For two factors we only need this argument in one coordinate, as
regular countably compact sequential spaces preserve sequentiality
on taking the product with any sequential space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {K : Type u} [TopologicalSpace K] [CompactSpace K]

/-- The range has compact regular closure. -/
def GoodRange (f : K → X) : Prop :=
  CompactSpace (closure (range f)) ∧ RegularSpace (closure (range f))

/-- Preregularity handles arbitrary compact sources. -/
theorem range_r1 [R1Space X] {f : K → X} (hf : Continuous f) : GoodRange f := by
  have := isCompact_iff_compactSpace.mp (isCompact_range hf).closure
  exact ⟨this, inferInstance⟩

/-- Hausdorff compact subspaces also handle arbitrary compact sources. -/
theorem range_compact (h : R1Space X ∨ CompactTests.KOneHausdorff X)
    {f : K → X} (hf : Continuous f) : GoodRange f := by
  rcases h with h | h
  · exact range_r1 hf
  have := CompactTests.k1h_kc (X := X)
  have hc := isCompact_range hf
  unfold GoodRange
  rw [(KCSpace.isClosed_of_isCompact _ hc).closure_eq]
  have := isCompact_iff_compactSpace.mp hc
  have := h.out _ hc
  exact ⟨inferInstance, inferInstance⟩

/-- Weak Hausdorffness suffices on compact Hausdorff sources. -/
theorem range_hausdorff [T2Space K] (h : R1Space X ∨ WeakHausdorffSpace X)
    {f : K → X} (hf : Continuous f) : GoodRange f := by
  rcases h with h | h
  · exact range_r1 hf
  unfold GoodRange
  rw [(WeakHausdorffSpace.isClosed_range hf).closure_eq]
  have := isCompact_iff_compactSpace.mp (isCompact_range hf)
  have := CompactTests.hausdorff_image hf
  exact ⟨inferInstance, inferInstance⟩

omit [CompactSpace K] in
private theorem closed_preimage [SequentialSpace X] {f : X → Y} {A : Set Y}
    (ha : IsSeqClosed A) (hf : Continuous f) : IsClosed (f ⁻¹' A) :=
  IsSeqClosed.isClosed fun _ _ hu ht ↦ ha hu (hf.continuousAt.tendsto.comp ht)

variable [SequentialSpace X] [SequentialSpace Y]

omit [CompactSpace K] in
private theorem closed_prod {f : K → X × Y} (hf : Continuous f) {A : Set (X × Y)}
    (ha : IsSeqClosed A)
    (hx : GoodRange (Prod.fst ∘ f)) : IsClosed (f ⁻¹' A) := by
  let S := closure (range (Prod.fst ∘ f))
  have : SequentialSpace S := CompactHausdorff.sequentialSpace_of_isClosedEmbedding
    isClosed_closure.isClosedEmbedding_subtypeVal
  have : CompactSpace S := hx.1
  have : RegularSpace S := hx.2
  have : SequentialSpace (S × Y) := sequential
  have h := closed_preimage (f := fun p : S × Y ↦ (p.1.val, p.2)) ha
    ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  exact h.preimage ((hf.fst.codRestrict (fun k ↦ subset_closure (mem_range_self k))).prodMk hf.snd)

/-- One preregular factor or one factor with Hausdorff compact subspaces
suffices when a product of sequential spaces is compactly coherent. -/
theorem sequential_coherent [CompactlyCoherentSpace (X × Y)]
    (hx : R1Space X ∨ CompactTests.KOneHausdorff X) : SequentialSpace (X × Y) := by
  refine ⟨fun A ha ↦ (CompactlyCoherentSpace.isClosed_iff _).mpr fun L hl ↦ ?_⟩
  have := isCompact_iff_compactSpace.mp hl
  exact closed_prod continuous_subtypeVal ha
    (range_compact hx (continuous_fst.comp continuous_subtypeVal))

/-- With compact generation it suffices that one factor be weak Hausdorff. -/
theorem sequential_generated [CompactlyGeneratedSpace (X × Y)] [WeakHausdorffSpace X] :
    SequentialSpace (X × Y) := by
  refine ⟨fun A ha ↦ CompactlyGeneratedSpace.isClosed' fun _ _ _ _ f hf ↦ ?_⟩
  exact closed_prod hf ha (range_hausdorff (.inr inferInstance) hf.fst)

variable {I : Type} [Countable I] {Z : I → Type u} [∀ i, TopologicalSpace (Z i)]
  [∀ i, SequentialSpace (Z i)]

omit [CompactSpace K] in
private theorem closed_pi {f : K → ∀ i, Z i} (hf : Continuous f) {A : Set (∀ i, Z i)}
    (ha : IsSeqClosed A) (h : ∀ i, GoodRange (fun k ↦ f k i)) : IsClosed (f ⁻¹' A) := by
  let S (i : I) := closure (range (fun k ↦ f k i))
  have : ∀ i, SequentialSpace (S i) := fun _ ↦
    CompactHausdorff.sequentialSpace_of_isClosedEmbedding
      isClosed_closure.isClosedEmbedding_subtypeVal
  have : ∀ i, CompactSpace (S i) := fun i ↦ (h i).1
  have : ∀ i, RegularSpace (S i) := fun i ↦ (h i).2
  have : SequentialSpace (∀ i, S i) := sequential_pi
  have hc := closed_preimage (f := fun (x : ∀ i, S i) i ↦ (x i).val) ha
    (continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i))
  refine hc.preimage (f := fun k i ↦ ⟨f k i, subset_closure (mem_range_self k)⟩)
    (continuous_pi fun i ↦ ?_)
  exact ((continuous_apply i).comp hf).codRestrict _

/-- The compact coherence criterion for countable products. -/
theorem sequential_coherent_pi [CompactlyCoherentSpace (∀ i, Z i)]
    (h : ∀ i, R1Space (Z i) ∨ CompactTests.KOneHausdorff (Z i)) :
    SequentialSpace (∀ i, Z i) := by
  refine ⟨fun A ha ↦ (CompactlyCoherentSpace.isClosed_iff _).mpr fun L hl ↦ ?_⟩
  have := isCompact_iff_compactSpace.mp hl
  exact closed_pi continuous_subtypeVal ha fun i ↦
    range_compact (h i) ((continuous_apply i).comp continuous_subtypeVal)

/-- The compact generation criterion for countable products. -/
theorem sequential_generated_pi [CompactlyGeneratedSpace (∀ i, Z i)]
    (h : ∀ i, R1Space (Z i) ∨ WeakHausdorffSpace (Z i)) :
    SequentialSpace (∀ i, Z i) := by
  refine ⟨fun A ha ↦ CompactlyGeneratedSpace.isClosed' fun _ _ _ _ f hf ↦ ?_⟩
  exact closed_pi hf ha fun i ↦ range_hausdorff (h i) ((continuous_apply i).comp hf)

end TopologyByExample.Alpha.CompactProducts
