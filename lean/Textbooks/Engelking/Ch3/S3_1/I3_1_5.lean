import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_3
open Set Topology
namespace Engelking

universe u v

/-- Auxiliary form of 3.1.5 for a compact set `K`: the open sets `(F s)ᶜ` cover the compact set
`K \ U`, so 3.1.3 yields finitely many members whose intersection, together with `K`, lies in `U`. -/
private theorem finite_reduction_of_isCompact_inter {X : Type u} [TopologicalSpace X] {S : Type v}
    {U : Set X} (hU : IsOpen U) (F : S → Set X) (hF : ∀ s, IsClosed (F s))
    {K : Set X} (hK : IsCompact K) (hsub : (⋂ s, F s) ⊆ U) :
    ∃ T : Set S, T.Finite ∧ (K ∩ ⋂ s ∈ T, F s) ⊆ U := by
  -- The part of `K` outside `U` is compact, being a closed subset of `K`.
  have hA : IsCompact (K ∩ Uᶜ) := hK.inter_right hU.isClosed_compl
  -- Each point of it lies outside some `F s`, since the full intersection lies inside `U`.
  have hcov : K ∩ Uᶜ ⊆ ⋃ s, (F s)ᶜ := by
    intro x hx
    rw [mem_iUnion]
    by_contra h
    simp only [not_exists, mem_compl_iff, not_not] at h
    exact hx.2 (hsub (mem_iInter.2 h))
  obtain ⟨T, hT, hTcov⟩ := isCompact_exists_finite_subcover hA (fun s => (F s)ᶜ)
    (fun s => (hF s).isOpen_compl) hcov
  refine ⟨T, hT, ?_⟩
  rintro x ⟨hxK, hxT⟩
  by_contra hxU
  have hxA : x ∈ K ∩ Uᶜ := ⟨hxK, hxU⟩
  obtain ⟨s, hsT, hxs⟩ := mem_iUnion₂.1 (hTcov hxA)
  exact hxs (mem_iInter₂.1 hxT s hsT)

/-- Engelking 3.1.5. Finite reduction of intersections inside an open set: if a family of closed
sets contains a compact member and its intersection lies in an open set `U`, then finitely many
members of the family already have intersection inside `U`. -/
theorem exists_finset_iInter_subset_of_isCompact_member
    {X : Type u} [TopologicalSpace X] {S : Type v}
    {U : Set X} (hU : IsOpen U) (F : S → Set X) (hF : ∀ s, IsClosed (F s))
    (hcpt : ∃ s₀, IsCompact (F s₀)) (hsub : (⋂ s, F s) ⊆ U) :
    ∃ T : Finset S, (⋂ s ∈ T, F s) ⊆ U := by
  classical
  obtain ⟨s₀, hs₀⟩ := hcpt
  obtain ⟨T, hT, hTsub⟩ := finite_reduction_of_isCompact_inter hU F hF hs₀ hsub
  refine ⟨insert s₀ hT.toFinset, ?_⟩
  have heq : (⋂ s ∈ hT.toFinset, F s) = ⋂ s ∈ T, F s := by
    ext x
    simp
  -- `F s₀` is the compact member; adding it to the finite family keeps the intersection in `U`.
  rw [Finset.set_biInter_insert, heq]
  exact hTsub

/-- Engelking 3.1.5 (the case "in particular, if `X` is compact"). If the ambient space is
compact, the finite reduction holds for any family of closed sets whose intersection lies in an
open set `U`. -/
theorem exists_finset_iInter_subset_of_compactSpace
    {X : Type u} [TopologicalSpace X] {S : Type v}
    {U : Set X} (hU : IsOpen U) (hX : Engelking.IsCompactSpace X)
    (F : S → Set X) (hF : ∀ s, IsClosed (F s)) (hsub : (⋂ s, F s) ⊆ U) :
    ∃ T : Finset S, (⋂ s ∈ T, F s) ⊆ U := by
  classical
  have huniv : IsCompact (univ : Set X) := @isCompact_univ X _ hX.2
  obtain ⟨T, hT, hTsub⟩ := finite_reduction_of_isCompact_inter hU F hF huniv hsub
  have heq : (⋂ s ∈ hT.toFinset, F s) = ⋂ s ∈ T, F s := by
    ext x
    simp
  refine ⟨hT.toFinset, ?_⟩
  rw [heq]
  intro x hx
  exact hTsub ⟨mem_univ x, hx⟩

end Engelking
