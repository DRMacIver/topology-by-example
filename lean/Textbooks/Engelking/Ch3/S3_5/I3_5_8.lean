import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_9
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.5.8. For a Tychonoff space `X`, local compactness (condition (i)) implies that the
remainder of every compactification of `X` is closed. This is the implication (i) ⇒ (ii). -/
theorem isClosed_remainder_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (hloc : IsLocallyCompactSpace X) :
    ∀ K : Compactification X, IsClosed K.remainder := by
  intro K
  have : T35Space X := isTychonoff_iff_t35Space.1 hX
  have hXlc : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hloc
  -- the image of `X` is homeomorphic to `X`, hence locally compact
  have hhomeo : X ≃ₜ Set.range K.c := K.isEmbedding.toHomeomorph
  have hMlc : LocallyCompactSpace (Set.range K.c) := hhomeo.symm.isOpenEmbedding.locallyCompactSpace
  -- by 3.3.9, the image is `F ∩ V` with `F` closed and `V` open in `cX`
  obtain ⟨F, V, hF, hV, hM⟩ :=
    exists_isClosed_isOpen_eq_inter_of_isLocallyCompactSpace (Set.range K.c)
      (isLocallyCompactSpace_iff_locallyCompactSpace.2 hMlc)
  -- the image is dense, so the closed set `F` must be all of `cX`
  have hFu : F = univ := by
    have hsub : Set.range K.c ⊆ F := by
      rw [hM]
      exact inter_subset_left
    have hcl : closure (Set.range K.c) ⊆ F := closure_minimal hsub hF
    rw [K.dense.closure_range] at hcl
    exact eq_univ_of_univ_subset hcl
  have hopen : IsOpen (Set.range K.c) := by
    rw [hM, hFu, univ_inter]
    exact hV
  show IsClosed (Set.range K.c)ᶜ
  exact hopen.isClosed_compl

/-- Engelking 3.5.8. For a Tychonoff space `X`, if the remainder of every compactification of `X` is
closed, then in particular some compactification has a closed remainder. This is the implication (ii) ⇒ (iii). -/
theorem exists_isClosed_remainder_of_forall_isClosed_remainder {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (h : ∀ K : Compactification X, IsClosed K.remainder) :
    ∃ K : Compactification X, IsClosed K.remainder := by
  have : T35Space X := isTychonoff_iff_t35Space.1 hX
  -- the Stone–Čech compactification serves as a witness
  let K : Compactification X :=
    { Y := StoneCech X
      c := stoneCechUnit
      isEmbedding := isEmbedding_stoneCechUnit
      dense := denseRange_stoneCechUnit }
  exact ⟨K, h K⟩

/-- Engelking 3.5.8. For a Tychonoff space `X`, if some compactification of `X` has a closed remainder,
then `X` is locally compact. This is the implication (iii) ⇒ (i). -/
theorem isLocallyCompactSpace_of_exists_isClosed_remainder {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (h : ∃ K : Compactification X, IsClosed K.remainder) :
    IsLocallyCompactSpace X := by
  obtain ⟨K, hK⟩ := h
  have : T35Space X := isTychonoff_iff_t35Space.1 hX
  -- the remainder is closed, so the image of `X` is open in the compact space `cX`
  have hopen : IsOpen (Set.range K.c) := by
    have hK' : IsClosed (Set.range K.c)ᶜ := hK
    exact isClosed_compl_iff.1 hK'
  -- an open subset of a locally compact Hausdorff space is locally compact
  have hMlc : LocallyCompactSpace (Set.range K.c) := hopen.locallyCompactSpace
  -- transfer back to `X` through the homeomorphism `X ≃ₜ c(X)`
  have hhomeo : X ≃ₜ Set.range K.c := K.isEmbedding.toHomeomorph
  have hXlc : LocallyCompactSpace X := hhomeo.isOpenEmbedding.locallyCompactSpace
  exact isLocallyCompactSpace_iff_locallyCompactSpace.2 hXlc

/-- Engelking 3.5.8. For a Tychonoff space `X`, the three conditions are equivalent: `X` is locally
compact; every compactification of `X` has a closed remainder; some compactification of `X` has a
closed remainder. Stated as a list of propositions that are pairwise equivalent. -/
theorem tfae_isLocallyCompactSpace_remainder_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    List.TFAE [IsLocallyCompactSpace X,
      ∀ K : Compactification X, IsClosed K.remainder,
      ∃ K : Compactification X, IsClosed K.remainder] := by
  tfae_have 1 → 2 := fun h => isClosed_remainder_of_isLocallyCompactSpace hX h
  tfae_have 2 → 3 := fun h => exists_isClosed_remainder_of_forall_isClosed_remainder hX h
  tfae_have 3 → 1 := fun h => isLocallyCompactSpace_of_exists_isClosed_remainder hX h
  tfae_finish

end Engelking
