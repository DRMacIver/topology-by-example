import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.1. For a subset `A` of a subspace `M`, `A` is closed in `M` exactly when
`A = M ∩ F` for some closed set `F` of `X`. -/
theorem isClosed_preimage_val_iff_exists_isClosed_inter {M A : Set X} (hA : A ⊆ M) :
    IsClosed (Subtype.val ⁻¹' A : Set M) ↔ ∃ F : Set X, IsClosed F ∧ A = M ∩ F := by
  constructor
  · intro hAc
    -- The complement of `A` in `M` is open in `M`, so it is `M ∩ U` for some open `U ⊆ X`.
    obtain ⟨U, hUo, hU⟩ := isOpen_induced_iff.mp hAc.isOpen_compl
    -- Membership of a point of `M` in `U` is the same as non-membership in `A`.
    have key : ∀ y : M, (y : X) ∈ U ↔ (y : X) ∉ A := by
      intro y
      have := congrArg (fun s : Set M => y ∈ s) hU
      simpa using this
    refine ⟨Uᶜ, hUo.isClosed_compl, ?_⟩
    -- Then `A = M \ (M \ A) = M ∩ (X \ U)`.
    ext x
    constructor
    · intro hx
      refine ⟨hA hx, ?_⟩
      intro hxU
      exact (key ⟨x, hA hx⟩).mp hxU hx
    · rintro ⟨hxM, hxU⟩
      by_contra hxA
      exact hxU ((key ⟨x, hxM⟩).mpr hxA)
  · rintro ⟨F, hF, rfl⟩
    -- The preimage of `M ∩ F` under the inclusion is the preimage of the closed set `F`.
    have : (Subtype.val ⁻¹' (M ∩ F) : Set M) = Subtype.val ⁻¹' F := by
      rw [Set.preimage_inter, Subtype.coe_preimage_self, Set.univ_inter]
    rw [this]
    exact hF.preimage continuous_subtype_val

/-- Engelking 2.1.1. For a subset `A` of a subspace `M`, the closure of `A` inside `M`, viewed
as a subset of `X`, is the closure of `A` in `X` intersected with `M`. -/
theorem image_val_closure_preimage_eq_closure_inter {M A : Set X} (hA : A ⊆ M) :
    Subtype.val '' closure (Subtype.val ⁻¹' A : Set M) = closure A ∩ M := by
  -- Closure in the subspace is the preimage of the closure of the image in `X`.
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  -- Pushing the preimage forward through the inclusion gives an intersection with `M`.
  rw [Subtype.image_preimage_coe, Subtype.image_preimage_coe, inter_eq_right.mpr hA,
    inter_comm]

end Engelking
