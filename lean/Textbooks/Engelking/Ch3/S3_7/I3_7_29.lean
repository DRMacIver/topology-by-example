import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Helper: the fold map `M ⊕ X → X` (inclusion on the piece `M`, identity on `X`). -/
private def foldMap {X : Type u} [TopologicalSpace X] (M : Set X) : M ⊕ X → X :=
  Sum.elim Subtype.val id

/-- Helper: the fold map is a perfect mapping when `X` is Hausdorff and `M` is closed. -/
private theorem foldMap_isPerfectMapping {X : Type u} [TopologicalSpace X] (hT2 : T2Space X)
    (M : Set X) (hM : IsClosed M) : IsPerfectMapping (foldMap M) := by
  refine isPerfectMapping_iff.2 ⟨inferInstance, ?_, ?_⟩
  · rw [isClosedMapping_iff]
    refine ⟨?_, ?_⟩
    · unfold foldMap
      exact continuous_sumElim.2 ⟨continuous_subtype_val, continuous_id⟩
    · unfold foldMap
      rw [isClosedMap_sum]
      exact ⟨hM.isClosedEmbedding_subtypeVal.isClosedMap, IsClosedMap.id⟩
  · intro y
    have hsub : foldMap M ⁻¹' {y} ⊆ {Sum.inr y} ∪ Sum.inl '' (Subtype.val ⁻¹' {y}) := by
      rintro (a | b) h
      · exact Or.inr ⟨a, h, rfl⟩
      · exact Or.inl (by simpa [foldMap] using h)
    have hsubs : (Subtype.val ⁻¹' {y} : Set M).Subsingleton :=
      fun a ha b hb => Subtype.ext (ha.trans hb.symm)
    exact (((Set.finite_singleton _).union (hsubs.finite.image _)).subset hsub).isCompact

/-- Engelking 3.7.29. For a topological property `P` that is an inverse invariant of perfect
mappings and hereditary with respect to clopen subsets: every closed subspace of a Hausdorff
space with `P` has `P`. -/
theorem hasProperty_closed_subspace_of_hausdorff {P : SpaceProperty.{u}}
    (hPtop : IsTopologicalProperty P)
    (hPinv : IsInverseInvariantOf P perfectMappingClass)
    (hPclopen : ∀ (X : Type u) [TopologicalSpace X], P X → ∀ M : Set X, IsClopen M → P M) :
    ∀ (X : Type u) [TopologicalSpace X], T2Space X → P X →
      ∀ M : Set X, IsClosed M → P M := by
  intro X _ hT2 hPX M hM
  -- The sum `M ⊕ X` maps perfectly onto `X`, so it has `P`.
  have hsum : P (M ⊕ X) :=
    hPinv (M ⊕ X) X (foldMap M) (foldMap_isPerfectMapping hT2 M hM)
      (foldMap_isPerfectMapping hT2 M hM).continuous
      (fun x => ⟨Sum.inr x, rfl⟩) hPX
  -- The copy of `M` inside the sum is clopen, hence has `P`.
  have hS : P (Set.range (Sum.inl : M → M ⊕ X)) :=
    hPclopen (M ⊕ X) hsum _ isClopen_range_inl
  -- `M` is homeomorphic to that copy, so `M` has `P` as well.
  exact (isTopologicalProperty_iff.1 hPtop _ _ (homeomorphic_iff_nonempty.2 ⟨Topology.IsEmbedding.inl.toHomeomorph⟩)).2 hS

end Engelking
