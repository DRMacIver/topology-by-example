import Engelking.Glossary.Ch8
import Engelking.Ch3.S3_5.I3_5_5
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.11. For a Tychonoff space `X` and a compactification `K` of `X`, the relation `proxOfCompactification K`
(sets `A`, `B` are close when the closures of their images in `cX` meet) is a proximity on `X`. -/
theorem isProximity_proxOfCompactification {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (K : Compactification X) :
    IsProximity (proxOfCompactification K) := by
  have _ := hX
  refine ⟨fun A B h => ?_, fun A B C => ?_, fun x y => ?_, ?_, fun A B hAB => ?_⟩
  · unfold proxOfCompactification at h ⊢
    rwa [Set.inter_comm] at h
  · unfold proxOfCompactification
    rw [Set.image_union, closure_union, Set.inter_union_distrib_left, Set.union_nonempty]
  · unfold proxOfCompactification
    rw [Set.image_singleton, Set.image_singleton, (isClosed_singleton (x := K.c x)).closure_eq,
      (isClosed_singleton (x := K.c y)).closure_eq]
    constructor
    · rintro ⟨z, hz1, hz2⟩
      rw [Set.mem_singleton_iff] at hz1 hz2
      exact K.isEmbedding.injective (hz1.symm.trans hz2)
    · rintro rfl
      exact ⟨K.c x, rfl, rfl⟩
  · intro h
    unfold proxOfCompactification at h
    rw [Set.image_empty, closure_empty, Set.empty_inter] at h
    exact Set.not_nonempty_empty h
  · unfold proxOfCompactification at hAB
    have hdisj : Disjoint (closure (K.c '' A)) (closure (K.c '' B)) :=
      Set.disjoint_iff_inter_eq_empty.mpr (Set.not_nonempty_iff_eq_empty.mp hAB)
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
      SeparatedNhds.of_isCompact_isCompact isClosed_closure.isCompact isClosed_closure.isCompact hdisj
    have hCsub : closure (K.c '' (K.c ⁻¹' Uᶜ)) ⊆ Uᶜ :=
      closure_minimal (Set.image_preimage_subset _ _) hU.isClosed_compl
    have hDsub : closure (K.c '' (K.c ⁻¹' Vᶜ)) ⊆ Vᶜ :=
      closure_minimal (Set.image_preimage_subset _ _) hV.isClosed_compl
    refine ⟨K.c ⁻¹' Uᶜ, K.c ⁻¹' Vᶜ, ?_, ?_, ?_⟩
    · rintro ⟨z, hz1, hz2⟩
      exact hCsub hz2 (hAU hz1)
    · rintro ⟨z, hz1, hz2⟩
      exact hDsub hz2 (hBV hz1)
    · refine Set.eq_univ_of_forall fun x => ?_
      by_cases h : K.c x ∈ U
      · exact Or.inr fun hv => Set.disjoint_left.mp hUV h hv
      · exact Or.inl h

/-- Engelking 8.4.11. For a Tychonoff space `X` and compactifications `K₁`, `K₂` of `X`, the proximities induced by
them coincide exactly when the compactifications are equivalent. -/
theorem proxOfCompactification_eq_iff_compactificationEquiv {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (K₁ K₂ : Compactification X) :
    proxOfCompactification K₁ = proxOfCompactification K₂ ↔ CompactificationEquiv K₁ K₂ := by
  have _ := hX
  constructor
  · intro h
    refine (compactificationEquiv_iff_disjoint_closure_images K₁ K₂).mpr ?_
    intro A B _ _
    have h' : proxOfCompactification K₁ A B ↔ proxOfCompactification K₂ A B := by rw [h]
    unfold proxOfCompactification at h'
    rw [← Set.not_nonempty_iff_eq_empty, ← Set.not_nonempty_iff_eq_empty]
    exact not_iff_not.mpr h'
  · intro hE
    have key : ∀ A B : Set X, proxOfCompactification K₁ A B ↔ proxOfCompactification K₂ A B := by
      intro A B
      have hiff := (compactificationEquiv_iff_disjoint_closure_images K₁ K₂).mp hE (closure A) (closure B)
        isClosed_closure isClosed_closure
      rw [closure_image_closure K₁.isEmbedding.continuous, closure_image_closure K₁.isEmbedding.continuous,
        closure_image_closure K₂.isEmbedding.continuous, closure_image_closure K₂.isEmbedding.continuous] at hiff
      unfold proxOfCompactification
      rw [← Set.not_nonempty_iff_eq_empty, ← Set.not_nonempty_iff_eq_empty] at hiff
      exact not_iff_not.mp hiff
    exact funext fun A => funext fun B => propext (key A B)

end Engelking
