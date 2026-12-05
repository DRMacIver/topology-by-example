import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_1.I2_1_11
import Engelking.Ch3.S3_3.I3_3_12
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.18. A Hausdorff space is a k-space if and only if a set is closed as soon as its
intersection with every compact subspace is closed in that subspace. The characterisation uses the
glossary's `IsKSpace` and the compact-subspace notion `IsCompactSpace` (§3.1). -/
theorem isKSpace_iff_isClosed_of_forall_compact_inter {X : Type u} [TopologicalSpace X] [T2Space X] :
    IsKSpace X ↔
      ∀ A : Set X,
        (∀ Z : Set X, IsCompactSpace ↥Z → IsClosed (Subtype.val ⁻¹' A : Set ↥Z)) → IsClosed A := by
  constructor
  · -- Forward: use a quotient map from a locally compact space; closedness is tested on `Y`.
    rintro hk A hA
    obtain ⟨-, Y, instY, f, hLC, hf⟩ := hk
    obtain ⟨hfc, hq⟩ := isQuotientMapping_iff.1 hf
    have hcl : IsClosed (f ⁻¹' A) := by
      refine closure_subset_iff_isClosed.1 ?_
      intro y hy
      obtain ⟨U, ⟨hUo, hyU⟩, hcomp⟩ := hLC y
      have hcpK : CompactSpace ↥(closure U) := (isCompactSpace_iff.1 hcomp).2
      have hKc : IsCompact (closure U) := isCompact_iff_compactSpace.2 hcpK
      have hZc : IsCompact (f '' closure U) := hKc.image hfc
      have hZcl : IsClosed (f '' closure U) := hZc.isClosed
      have hZcomp : IsCompactSpace ↥(f '' closure U) :=
        isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hZc⟩
      -- `A ∩ f(Ū)` is closed in `X`: it is closed in the compact subspace `f(Ū)`, which is closed.
      have hAZ : IsClosed (f '' closure U ∩ A) := by
        have h1 := hA (f '' closure U) hZcomp
        have h2 := hZcl.isClosedEmbedding_subtypeVal.isClosedMap _ h1
        rwa [Subtype.image_preimage_coe] at h2
      have hpre : IsClosed (f ⁻¹' (f '' closure U ∩ A)) := hAZ.preimage hfc
      have hsub : U ∩ f ⁻¹' A ⊆ f ⁻¹' (f '' closure U ∩ A) := by
        rintro w ⟨hwU, hwA⟩
        exact ⟨⟨w, subset_closure hwU, rfl⟩, hwA⟩
      have hy' : y ∈ closure (U ∩ f ⁻¹' A) := hUo.inter_closure ⟨hyU, hy⟩
      exact (closure_minimal hsub hpre hy').2
    exact ((isQuotientMap_iff_isClosed.1 hq).2 A).2 hcl
  · -- Backward: the fold map from the sum of the compact subspaces is a quotient mapping.
    intro h
    have hsum : ∀ Z : ↥(nonemptyCompactFamily X), Engelking.IsLocallyCompactSpace ↥(Z.1) := by
      intro Z x
      have hZ : Z.1.Nonempty ∧ IsCompactSpace ↥(Z.1) := Z.2
      obtain ⟨hT2, hcp⟩ := isCompactSpace_iff.1 hZ.2
      refine ⟨Set.univ, ⟨isOpen_univ, Set.mem_univ x⟩, ?_⟩
      rw [closure_univ]
      exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_univ⟩
    have hLC : Engelking.IsLocallyCompactSpace (Xtilde X) :=
      (isLocallyCompactSpace_sigma_iff (X := fun Z : ↥(nonemptyCompactFamily X) => ↥(Z.1))).2 hsum
    have hsurj : Function.Surjective (Xtilde.fold X) := by
      intro x
      have hx : IsCompactSpace ↥({x} : Set X) :=
        isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_singleton⟩
      have hmem : ({x} : Set X) ∈ nonemptyCompactFamily X :=
        ⟨Set.singleton_nonempty x, hx⟩
      exact ⟨⟨⟨{x}, hmem⟩, ⟨x, rfl⟩⟩, rfl⟩
    have hQ : IsQuotientMapping (Xtilde.fold X) := by
      refine isQuotientMapping_iff.2 ⟨Xtilde.continuous_fold X, ?_⟩
      refine isQuotientMap_iff_isClosed.2 ⟨hsurj, fun s => ⟨fun hs => hs.preimage (Xtilde.continuous_fold X), fun hs => ?_⟩⟩
      refine h s (fun Z hZ => ?_)
      by_cases hne : Z.Nonempty
      · have hmem : Z ∈ nonemptyCompactFamily X := ⟨hne, hZ⟩
        have hg : Continuous (fun z : ↥Z => (⟨⟨Z, hmem⟩, z⟩ : Xtilde X)) :=
          continuous_sigmaMk (σ := fun Z : ↥(nonemptyCompactFamily X) => ↥(Z.1)) (i := ⟨Z, hmem⟩)
        have heq : (Subtype.val ⁻¹' s : Set ↥Z) =
            (fun z : ↥Z => (⟨⟨Z, hmem⟩, z⟩ : Xtilde X)) ⁻¹' (Xtilde.fold X ⁻¹' s) := rfl
        rw [heq]
        exact hs.preimage hg
      · have hempty : IsEmpty ↥Z := ⟨fun z => hne ⟨z.1, z.2⟩⟩
        rw [Set.eq_empty_of_isEmpty (Subtype.val ⁻¹' s : Set ↥Z)]
        exact isClosed_empty
    exact ⟨inferInstance, Xtilde X, inferInstance, Xtilde.fold X, hLC, hQ⟩

end Engelking
