import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.4.D.Z-X-directed. For a Hausdorff space `X`, the family `𝒵(X)` of non-empty compact
subspaces, ordered by inclusion, is directed: any two members have a common upper bound in `𝒵(X)`. -/
theorem nonemptyCompactFamily_exists_upperBound (X : Type u) [TopologicalSpace X] [T2Space X] :
    ∀ C₁ ∈ nonemptyCompactFamily X, ∀ C₂ ∈ nonemptyCompactFamily X,
      ∃ C ∈ nonemptyCompactFamily X, C₁ ⊆ C ∧ C₂ ⊆ C := by
  intro C₁ h₁ C₂ h₂
  -- The union of two non-empty compact sets is non-empty and compact. Hausdorffness of the
  -- subspace comes for free from the Hausdorffness of `X`.
  have hne : (C₁ ∪ C₂).Nonempty := h₁.1.mono subset_union_left
  have hcpt : IsCompact (C₁ ∪ C₂) :=
    (isCompact_iff_compactSpace.2 h₁.2.2).union (isCompact_iff_compactSpace.2 h₂.2.2)
  exact ⟨C₁ ∪ C₂, ⟨hne, inferInstance, isCompact_iff_compactSpace.1 hcpt⟩,
    subset_union_left, subset_union_right⟩

end Engelking
