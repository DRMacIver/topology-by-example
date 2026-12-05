import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.6. The family `𝒟_X` of all entourages of the diagonal of `X` is a uniformity on `X`
(the discrete uniformity). -/
theorem discreteUniformity_isUniformity (X : Type u) :
    IsUniformity (discreteUniformity X) :=
  isUniformity_discreteUniformity X

/-- Engelking 8.1.6 (auxiliary). The ball of radius `Δ` about a point `x` is the singleton `{x}`. -/
theorem ballOf_diag_eq_singleton {X : Type u} (x : X) :
    ballOf x (SetRel.id : Set (X × X)) = {x} := by
  ext y
  rw [mem_ballOf, mem_singleton_iff]
  constructor
  · intro h
    exact (h : x = y).symm
  · intro h
    exact (h.symm : x = y)

/-- Engelking 8.1.6. The one-element family `{Δ}` is a base for the discrete uniformity `𝒟_X`. -/
theorem discreteUniformity_isBaseForUniformity_diag (X : Type u) :
    IsBaseForUniformity (discreteUniformity X) {(SetRel.id : Set (X × X))} := by
  refine ⟨singleton_subset_iff.2 (isDiagEntourage_id X), fun V hV => ?_⟩
  exact ⟨SetRel.id, mem_singleton _, hV.1⟩

/-- Engelking 8.1.6. The weight `w(𝒟_X)` of the discrete uniformity is `1`. -/
theorem discreteUniformity_uniformityWeight_eq_one (X : Type u) :
    uniformityWeight (discreteUniformity X) = 1 := by
  have hbase : IsBaseForUniformity (discreteUniformity X) {(SetRel.id : Set (X × X))} :=
    discreteUniformity_isBaseForUniformity_diag X
  apply le_antisymm
  · exact csInf_le' ⟨{(SetRel.id : Set (X × X))}, hbase, by simp⟩
  · apply le_csInf
    · exact ⟨_, {(SetRel.id : Set (X × X))}, hbase, rfl⟩
    · rintro κ ⟨B, hB, rfl⟩
      obtain ⟨W, hW⟩ := (discreteUniformity_isUniformity X).nonempty
      obtain ⟨W', hW', -⟩ := hB.2 W hW
      have hne : Cardinal.mk B ≠ 0 := by
        rw [Cardinal.mk_ne_zero_iff]
        exact ⟨⟨W', hW'⟩⟩
      exact Cardinal.one_le_iff_ne_zero.2 hne

/-- Engelking 8.1.6. Every cover of the set `X` is uniform with respect to the discrete uniformity. -/
theorem discreteUniformity_isUniformCover_of_isCoverSet (X : Type u) :
    ∀ 𝒜 : Set (Set X), IsCoverSet 𝒜 → IsUniformCover (discreteUniformity X) 𝒜 := by
  intro 𝒜 hcov
  refine ⟨hcov, SetRel.id, isDiagEntourage_id X, fun x => ?_⟩
  have hx : x ∈ ⋃₀ 𝒜 := by
    rw [hcov]
    exact mem_univ x
  obtain ⟨A, hA, hxA⟩ := hx
  refine ⟨A, hA, ?_⟩
  unfold ballCover
  rw [ballOf_diag_eq_singleton]
  exact singleton_subset_iff.2 hxA

/-- Engelking 8.1.6. Every subset of `X` is open in the topology induced by the discrete uniformity. -/
theorem discreteUniformity_isOpen_of_subset {X : Type u} (A : Set X) :
    IsOpen[topOfUniformity (discreteUniformity X) (discreteUniformity_isUniformity X)] A := by
  rw [isOpen_topOfUniformity_iff]
  intro x hx
  refine ⟨SetRel.id, isDiagEntourage_id X, ?_⟩
  rw [ballOf_diag_eq_singleton]
  exact singleton_subset_iff.2 hx

/-- Engelking 8.1.6. The discrete uniformity induces the discrete topology on `X`. -/
theorem discreteUniformity_topOfUniformity_discrete (X : Type u) :
    @DiscreteTopology X
      (topOfUniformity (discreteUniformity X) (discreteUniformity_isUniformity X)) := by
  let T : TopologicalSpace X :=
    topOfUniformity (discreteUniformity X) (discreteUniformity_isUniformity X)
  exact discreteTopology_iff_isOpen_singleton.2 fun a => discreteUniformity_isOpen_of_subset ({a} : Set X)

end Engelking
