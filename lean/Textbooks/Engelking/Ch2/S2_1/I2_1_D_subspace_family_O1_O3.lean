import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_1.I1_1_D_O1_O3_

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.D.subspace-family-O1-O3 (auxiliary, LOCAL DEF). For a subset `M` of `X`, the
family of subsets of the subspace `M` of the form `M ∩ U` with `U` open in `X`, where `M ∩ U` is
written as the preimage of `U` under the inclusion of `M`. -/
-- LOCAL DEF
def subspaceFamily (M : Set X) : Set (Set ↥M) :=
  {A | ∃ U : Set X, IsOpen U ∧ A = (Subtype.val : ↥M → X) ⁻¹' U}

/-- Engelking 2.1.D.subspace-family-O1-O3. The family of traces `M ∩ U` satisfies (O1), first
part: the empty set belongs to it. -/
theorem subspaceFamily_empty_mem (M : Set X) : (∅ : Set ↥M) ∈ subspaceFamily M := by
  -- `∅ = M ∩ ∅`: the preimage of the empty open set.
  exact ⟨∅, isOpen_empty, (preimage_empty).symm⟩

/-- Engelking 2.1.D.subspace-family-O1-O3. The family of traces `M ∩ U` satisfies (O1), second
part: the whole subspace belongs to it. -/
theorem subspaceFamily_univ_mem (M : Set X) : (univ : Set ↥M) ∈ subspaceFamily M := by
  -- `M = M ∩ X`: the preimage of the whole (open) space.
  exact ⟨univ, isOpen_univ, (preimage_univ).symm⟩

/-- Engelking 2.1.D.subspace-family-O1-O3. The family of traces `M ∩ U` satisfies (O2): it is
closed under pairwise intersections. -/
theorem subspaceFamily_inter_mem (M : Set X) :
    ∀ A₁ ∈ subspaceFamily M, ∀ A₂ ∈ subspaceFamily M, A₁ ∩ A₂ ∈ subspaceFamily M := by
  rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩
  -- `(M ∩ U) ∩ (M ∩ V) = M ∩ (U ∩ V)`, and `U ∩ V` is open.
  exact ⟨U ∩ V, hU.inter hV, (preimage_inter).symm⟩

/-- Engelking 2.1.D.subspace-family-O1-O3. The family of traces `M ∩ U` satisfies (O3): it is
closed under arbitrary unions. -/
theorem subspaceFamily_sUnion_mem (M : Set X) :
    ∀ S : Set (Set ↥M), S ⊆ subspaceFamily M → ⋃₀ S ∈ subspaceFamily M := by
  intro S hS
  -- Each member of `S` is a trace `M ∩ U_A`; pick the witnesses.
  choose! U hUo hUeq using fun A (hA : A ∈ S) => hS hA
  refine ⟨⋃ A ∈ S, U A, isOpen_biUnion fun A hA => hUo A hA, ?_⟩
  -- `⋃ S = M ∩ ⋃ U_A`.
  ext x
  simp only [mem_sUnion, mem_preimage, mem_iUnion, exists_prop]
  constructor
  · rintro ⟨A, hA, hxA⟩
    exact ⟨A, hA, by rw [hUeq A hA] at hxA; exact hxA⟩
  · rintro ⟨A, hA, hx⟩
    exact ⟨A, hA, by rw [hUeq A hA]; exact hx⟩

/-- Engelking 2.1.D.subspace-family-O1-O3. The family of traces `M ∩ U` with `U` open in `X`
satisfies (O1)-(O3), in the sense of the glossary predicate `IsTopologyFamily`. -/
theorem subspaceFamily_isTopologyFamily (M : Set X) : IsTopologyFamily (subspaceFamily M) :=
  ⟨subspaceFamily_empty_mem M, subspaceFamily_univ_mem M,
    subspaceFamily_inter_mem M, subspaceFamily_sUnion_mem M⟩

end Engelking
