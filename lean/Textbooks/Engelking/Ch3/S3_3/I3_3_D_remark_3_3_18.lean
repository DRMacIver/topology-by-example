import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_18
open Set Topology
namespace Engelking

universe u

/-- If every `A ∩ Z` is compact or closed in `X`, then `A` meets each compact `Z` in a set that is
closed in `Z`. -/
private theorem closed_in_subspace_of_compact_or_closed {X : Type u} [TopologicalSpace X] [T2Space X]
    (A : Set X) (h : ∀ Z : Set X, IsCompactSpace ↥Z → IsCompact (A ∩ Z) ∨ IsClosed (A ∩ Z))
    (Z : Set X) (hZ : IsCompactSpace ↥Z) : IsClosed (Subtype.val ⁻¹' A : Set ↥Z) := by
  -- In a Hausdorff space compact sets are closed, so `A ∩ Z` is closed in `X` in either case.
  have hc : IsClosed (A ∩ Z) := by
    rcases h Z hZ with hc | hc
    · exact hc.isClosed
    · exact hc
  have heq : (Subtype.val ⁻¹' A : Set ↥Z) = Subtype.val ⁻¹' (A ∩ Z) :=
    Set.ext fun z => ⟨fun hz => ⟨hz, z.2⟩, fun hz => hz.1⟩
  rw [heq]
  exact hc.preimage continuous_subtype_val

/-- Conversely, if every `A ∩ Z` is closed in the subspace `Z` for each compact `Z`, then for each
compact `Z` the set `A ∩ Z` is closed in `X` (compact sets are closed in a Hausdorff space). -/
private theorem compact_or_closed_of_closed_in_subspace {X : Type u} [TopologicalSpace X] [T2Space X]
    (A : Set X) (h : ∀ Z : Set X, IsCompactSpace ↥Z → IsClosed (Subtype.val ⁻¹' A : Set ↥Z))
    (Z : Set X) (hZ : IsCompactSpace ↥Z) : IsCompact (A ∩ Z) ∨ IsClosed (A ∩ Z) := by
  right
  have hZc : IsClosed Z := (isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hZ).2).isClosed
  have h1 := hZc.isClosedEmbedding_subtypeVal.isClosedMap _ (h Z hZ)
  rw [Subtype.image_preimage_coe] at h1
  rwa [Set.inter_comm] at h1

/-- Engelking 3.3.D.remark-3.3.18. In the characterisation of k-spaces by closed sets (3.3.18), the
hypothesis that each intersection `A ∩ Z` is closed in `Z` may be replaced by the hypothesis that
each `A ∩ Z` is compact or closed in `X`. Stated for a Hausdorff space `X`: `X` is a k-space exactly
when every `A ⊆ X` is closed in `X` whenever, for each compact subspace `Z` of `X`, the set
`A ∩ Z` is compact or closed in `X`. "Compact in `X`" is Mathlib's `IsCompact`, which agrees with
Engelking's notion for subsets of a Hausdorff space. -/
theorem isKSpace_iff_closed_of_compact_or_closed_intersections {X : Type u} [TopologicalSpace X]
    [T2Space X] :
    IsKSpace X ↔
      ∀ A : Set X, (∀ Z : Set X, IsCompactSpace ↥Z → IsCompact (A ∩ Z) ∨ IsClosed (A ∩ Z)) →
        IsClosed A := by
  constructor
  · -- Forward: apply 3.3.18 after showing the compact-or-closed hypothesis gives closedness in `Z`.
    intro hk A hA
    exact (isKSpace_iff_isClosed_of_forall_compact_inter.1 hk) A
      (closed_in_subspace_of_compact_or_closed A hA)
  · -- Backward: apply the remark's hypothesis to the weaker 3.3.18 hypothesis.
    intro h
    exact isKSpace_iff_isClosed_of_forall_compact_inter.2 fun A hA =>
      h A (compact_or_closed_of_closed_in_subspace A hA)

end Engelking
