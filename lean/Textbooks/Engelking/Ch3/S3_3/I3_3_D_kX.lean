import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_10

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.3.D.kX. The family `𝒞` of subsets of `X` that meet every compact subspace in a
closed set satisfies (C1): both `X` and `∅` belong to it. -/
theorem kClosedFamily_satisfies_C1 {X : Type u} [TopologicalSpace X] :
    (univ : Set X) ∈ kClosedFamily X ∧ (∅ : Set X) ∈ kClosedFamily X := by
  refine ⟨mem_kClosedFamily.2 fun Z _ => ?_, KX.empty_mem_kClosedFamily⟩
  -- The whole space meets every compact subspace in that subspace, which is closed in itself.
  rw [Set.preimage_univ]
  exact isClosed_univ

/-- Engelking 3.3.D.kX. The family `𝒞` satisfies (C2): it is closed under finite unions. -/
theorem kClosedFamily_satisfies_C2 {X : Type u} [TopologicalSpace X] :
    ∀ F₁ ∈ kClosedFamily X, ∀ F₂ ∈ kClosedFamily X, F₁ ∪ F₂ ∈ kClosedFamily X :=
  fun _ h₁ _ h₂ => KX.union_mem_kClosedFamily h₁ h₂

/-- Engelking 3.3.D.kX. The family `𝒞` satisfies (C3): the intersection of any subfamily of `𝒞`
belongs to `𝒞`. -/
theorem kClosedFamily_satisfies_C3 {X : Type u} [TopologicalSpace X] :
    ∀ 𝒜 : Set (Set X), 𝒜 ⊆ kClosedFamily X → ⋂₀ 𝒜 ∈ kClosedFamily X :=
  fun 𝒜 h => KX.sInter_mem_kClosedFamily 𝒜 h

/-- Engelking 3.3.D.kX. The space `kX` is the set `X` whose closed sets are exactly the members of
the family `𝒞`, so the topology of `kX` has `𝒞` as its family of closed sets. -/
theorem KX.isClosed_iff_mem_kClosedFamily {X : Type u} [TopologicalSpace X] {A : Set (KX X)} :
    IsClosed A ↔ A ∈ kClosedFamily X :=
  KX.isClosed_iff.trans mem_kClosedFamily.symm

end Engelking
