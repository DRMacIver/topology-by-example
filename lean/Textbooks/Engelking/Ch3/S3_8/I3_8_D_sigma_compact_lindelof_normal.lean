import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_8.I3_8_2
import Engelking.Ch3.S3_8.I3_8_5
open Set Topology
namespace Engelking

universe u

/-- A compact subspace (in Engelking's sense, so Hausdorff and quasi-compact) is Lindelöf. -/
private lemma isLindelofSpace_of_isCompactSpace_subtype {X : Type u} [TopologicalSpace X]
    {A : Set X} (hA : IsCompactSpace ↥A) : IsLindelofSpace ↥A := by
  obtain ⟨h2, hc⟩ := isCompactSpace_iff.1 hA
  have := h2
  have := hc
  rw [isLindelofSpace_iff_mathlib]
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.8.D.sigma-compact-lindelof-normal. A regular space which is a countable union of
compact subspaces has the Lindelöf property. Regularity is in Engelking's sense (includes `T₁`). -/
theorem isLindelofSpace_of_isRegularSpace_countable_union_compact
    {X : Type u} [TopologicalSpace X] {S : Type u} [Countable S]
    (hreg : IsRegularSpace X) (K : S → Set X)
    (hK : ∀ s, IsCompactSpace ↥(K s)) (hcov : ⋃ s, K s = univ) :
    IsLindelofSpace X :=
  isLindelofSpace_of_countable_cover_by_lindelof_subspaces hreg K hcov
    (fun s => isLindelofSpace_of_isCompactSpace_subtype (hK s))

/-- Engelking 3.8.D.sigma-compact-lindelof-normal. The same space, a regular space which is a
countable union of compact subspaces, is normal. -/
theorem isNormalSpace_of_isRegularSpace_countable_union_compact
    {X : Type u} [TopologicalSpace X] {S : Type u} [Countable S]
    (hreg : IsRegularSpace X) (K : S → Set X)
    (hK : ∀ s, IsCompactSpace ↥(K s)) (hcov : ⋃ s, K s = univ) :
    IsNormalSpace X :=
  isNormalSpace_of_isLindelofSpace X
    (isLindelofSpace_of_isRegularSpace_countable_union_compact hreg K hK hcov)

end Engelking
