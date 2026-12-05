import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.3.15. Every uniformity `𝒰` on a compact space `X` is complete: if the topology induced by `𝒰` is
compact, then `(X, 𝒰)` is a complete uniform space. -/
theorem isCompleteUniform_of_isCompactUniform {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (hc : IsCompactUniform U) : IsCompleteUniform U := by
  -- The topology induced by `𝒰` is compact, so every family of closed sets with the finite intersection
  -- property has non-empty intersection. A complete uniformity needs exactly this for closed families.
  have hcs : @CompactSpace X (topOfUniformity U hU) := (isCompactUniform_iff_compactSpace hU).1 hc
  intro 𝓕 hcl hfip _
  have hclosed : ∀ A : 𝓕, @IsClosed X (topOfUniformity U hU) (A : Set X) := fun A =>
    (isUniformClosed_iff_isClosed hU).1 (hcl A A.2)
  have key := (@compactSpace_iff_closed_fip X (topOfUniformity U hU)).1 hcs
    (fun A : 𝓕 => (A : Set X)) hclosed hfip
  rw [Set.sInter_eq_iInter]
  exact key

end Engelking
