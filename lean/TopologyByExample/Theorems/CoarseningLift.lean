/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoarseningCompact

/-!
# Compact sets and maps from compactly generated domains under coarsening

State the consequences of the countable closed set test for a continuous bijection,
and specialise the diagonal test to the pointed construction on metrizable inputs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

open CompactTests

variable {X Y D : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace D]

section Coarsening

variable [SequentialSpace X] [UniqueSequentialLimitsSpace X]
  (e : X ≃ Y) (he : Continuous e)
  (h : ∀ C : Set X, C.Countable → IsClosed C → IsClosed (e '' C))
  (hc : ∀ A : Set X, IsClosed A → IsCountablyCompact A → IsCompact A)

include he h hc

/-- A continuous bijection retaining countable closed sets preserves compactness
of all subsets in both directions under the countable compactness criterion. -/
theorem isCompact_image_iff_of_countable_closed_images (K : Set X) :
    IsCompact (e '' K) ↔ IsCompact K := by
  refine ⟨fun hk ↦ ?_, fun hk ↦ hk.image he⟩
  have ht (C : Set X) (hs : C.Countable) (hd : IsClosed C) :
      IsClosed (e.symm ⁻¹' C) := by
    rw [← Equiv.image_eq_preimage_symm]
    exact h C hs hd
  have hi := hc _ (isClosed_image_of_countable_closed_preimages ht hk)
    (isCountablyCompact_image_of_countable_closed_preimages ht hk)
  rwa [e.image_eq_preimage_symm, image_preimage_eq _ e.symm.surjective] at hi

/-- Maps from compactly generated spaces are unchanged under such a coarsening. -/
theorem continuous_comp_iff_of_countable_closed_images [CompactlyGeneratedSpace D]
    (f : D → X) : Continuous (e ∘ f) ↔ Continuous f := by
  refine ⟨fun hf ↦ ?_, fun hf ↦ he.comp hf⟩
  apply continuous_of_compactlyGenerated_of_countable_closed_preimages _ hc
  intro C hs hd
  have hh := (h C hs hd).preimage hf
  rwa [preimage_comp, preimage_image_eq _ e.injective] at hh

end Coarsening

/-- All cocountable coarsenings of metrizable inputs satisfy the compact coincidence
test, even on nonseparable and noncompact inputs. -/
theorem CocountableAt.kTwoHausdorff_of_metrizable [MetrizableSpace X] {p : Nonempty X → X} :
    KTwoHausdorff (CocountableAt X p) := by
  have := t2_k1h (X := X)
  have := k1h_k2h (X := X)
  exact kTwoHausdorff_of_countable_closed_preimages (f := val) (fun _ _ e ↦ congrArg mk e)
    (fun _ ↦ isClosed_val_preimage) (fun _ _ ↦ isCompact_of_countablyCompact_metrizable)

/-- The global construction on metrizable inputs also satisfies the compact coincidence test. -/
theorem CocountableOpens.kTwoHausdorff_of_metrizable [MetrizableSpace X] :
    KTwoHausdorff (CocountableOpens X) := by
  have := t2_k1h (X := X)
  have := k1h_k2h (X := X)
  exact kTwoHausdorff_of_countable_closed_preimages (f := val) (fun _ _ e ↦ congrArg mk e)
    (fun _ ↦ isClosed_val_preimage) (fun _ _ ↦ isCompact_of_countablyCompact_metrizable)

end TopologyByExample
