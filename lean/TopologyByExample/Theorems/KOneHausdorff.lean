/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
import Mathlib.Tactic.TypeStar

/-!
# Hausdorff compact subspaces under maps, products and sums

A continuous injection suffices for reflection. Compact subspaces of a
product embed in products of their projections, and those of a sum split
into compact subspaces of the summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactTests.KOneHausdorff

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous injection preserves Hausdorffness of compacta in the reverse direction. -/
theorem of_injective {f : X → Y} (hf : Continuous f) (hi : Function.Injective f)
    [h : KOneHausdorff Y] : KOneHausdorff X := by
  constructor
  intro K hk
  have := h.out _ (hk.image hf)
  exact T2Space.of_injective_continuous
    (fun _ _ he ↦ Subtype.ext (hi (congrArg Subtype.val he)))
    (hf.restrict (mapsTo_image f K))

/-- Every subspace inherits the condition on compact subsets. -/
theorem of_embedding {f : X → Y} (hf : IsEmbedding f) [KOneHausdorff Y] : KOneHausdorff X :=
  of_injective hf.continuous hf.injective

/-- Every compact subspace of a k₁-Hausdorff space is regular. -/
theorem regular [h : KOneHausdorff X] (K : Set X) (hk : IsCompact K) : RegularSpace K := by
  have := h.out _ hk
  have := isCompact_iff_compactSpace.mp hk
  infer_instance

/-- A compact subspace projects to two compact Hausdorff subspaces. -/
theorem prod [h : KOneHausdorff X] [k : KOneHausdorff Y] : KOneHausdorff (X × Y) := by
  constructor
  intro K hk
  have := h.out _ (hk.image continuous_fst)
  have := k.out _ (hk.image continuous_snd)
  have hc := (continuous_fst.restrict (mapsTo_image Prod.fst K)).prodMk
    (continuous_snd.restrict (mapsTo_image Prod.snd K))
  refine T2Space.of_injective_continuous ?_ hc
  intro a b he
  exact Subtype.ext (Prod.ext (congrArg (fun z ↦ z.1.val) he)
    (congrArg (fun z ↦ z.2.val) he))

/-- Sections are embeddings when the factors are nonempty. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    KOneHausdorff (X × Y) ↔ KOneHausdorff X ∧ KOneHausdorff Y := by
  constructor
  · intro h
    exact ⟨of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
      of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩
  rintro ⟨h, k⟩
  exact prod

/-- Arbitrary products of k₁-Hausdorff spaces are k₁-Hausdorff. -/
theorem pi {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    [h : ∀ i, KOneHausdorff (A i)] : KOneHausdorff (∀ i, A i) := by
  constructor
  intro K hk
  have hT (i : ι) : T2Space (Function.eval i '' K) :=
    (h i).out _ (hk.image (continuous_apply i))
  have hc := continuous_pi fun i ↦
    (continuous_apply i).restrict (mapsTo_image (Function.eval i) K)
  refine T2Space.of_injective_continuous ?_ hc
  exact fun _ _ he ↦ Subtype.ext (funext fun i ↦ congrArg Subtype.val (congrFun he i))

/-- Constant sequences give the reverse implication for countable powers. -/
theorem power_iff : KOneHausdorff (ℕ → X) ↔ KOneHausdorff X :=
  ⟨fun _ ↦ of_injective (f := fun x _ ↦ x) (continuous_pi fun _ ↦ continuous_id)
    (fun _ _ he ↦ congrFun he 0), fun _ ↦ pi⟩

/-- A subspace of a disjoint sum is homeomorphic to the sum of its two traces. -/
noncomputable def sumTraces (K : Set (X ⊕ Y)) :
    ((Sum.inl ⁻¹' K) ⊕ (Sum.inr ⁻¹' K)) ≃ₜ K := by
  let f : (Sum.inl ⁻¹' K) → X ⊕ Y := Sum.inl ∘ Subtype.val
  let g : (Sum.inr ⁻¹' K) → X ⊕ Y := Sum.inr ∘ Subtype.val
  have hs : SeparatedNhds (range f) (range g) := by
    refine ⟨range Sum.inl, range Sum.inr, IsOpenEmbedding.inl.isOpen_range,
      IsOpenEmbedding.inr.isOpen_range, range_comp_subset_range _ _,
      range_comp_subset_range _ _, ?_⟩
    exact disjoint_left.mpr (by rintro _ ⟨a, rfl⟩ ⟨b, h⟩; cases h)
  have hf : IsEmbedding f := IsEmbedding.inl.comp .subtypeVal
  have hg : IsEmbedding g := IsEmbedding.inr.comp .subtypeVal
  have he : range (Sum.elim f g) = K := by
    ext z
    constructor
    · rintro ⟨a | b, rfl⟩
      · exact a.property
      · exact b.property
    cases z with
    | inl a => exact fun h ↦ ⟨.inl ⟨a, h⟩, rfl⟩
    | inr b => exact fun h ↦ ⟨.inr ⟨b, h⟩, rfl⟩
  exact (hf.sumElim_of_separatedNhds hg hs).toHomeomorph.trans (.setCongr he)

/-- In a disjoint sum the traces of a compact set are compact. -/
theorem sum_iff : KOneHausdorff (X ⊕ Y) ↔ KOneHausdorff X ∧ KOneHausdorff Y := by
  constructor
  · intro h
    exact ⟨of_embedding (IsEmbedding.inl (Y := Y)), of_embedding (IsEmbedding.inr (X := X))⟩
  rintro ⟨h, k⟩
  constructor
  intro K hk
  have := h.out _ (IsClosedEmbedding.inl.isCompact_preimage hk)
  have := k.out _ (IsClosedEmbedding.inr.isCompact_preimage hk)
  exact (sumTraces K).t2Space

end TopologyByExample.CompactTests.KOneHausdorff
