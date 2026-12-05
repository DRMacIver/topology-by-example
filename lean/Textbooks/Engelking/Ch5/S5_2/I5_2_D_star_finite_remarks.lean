import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.2.D.star-finite-remarks. Every star-finite family of subsets of a topological space is
point-finite. -/
theorem pointFinite_of_isStarFinite_remark {X : Type u} [TopologicalSpace X] {S : Type*}
    (A : S → Set X) (h : IsStarFinite A) :
    PointFinite A := by
  exact h.pointFinite

/-- Engelking 5.2.D.star-finite-remarks. A star-finite family of subsets of a topological space need not be
locally finite: there is a topological space with a star-finite family of its subsets that is not locally finite. -/
theorem exists_isStarFinite_not_locallyFiniteFamily_remark :
    ∃ (X : Type u) (_ : TopologicalSpace X) (S : Type u) (A : S → Set X),
      IsStarFinite A ∧ ¬ LocallyFiniteFamily A := by
  refine ⟨ULift.{u} ℕ, ⊤, ULift.{u} ℕ, fun s => ({s} : Set (ULift.{u} ℕ)), ?_, ?_⟩
  · -- The singletons are pairwise disjoint, so each `A s₀` meets only `A s₀` itself.
    intro s₀
    apply (Set.finite_singleton s₀).subset
    rintro s ⟨x, hx1, hx2⟩
    simp only [mem_singleton_iff] at hx1 hx2 ⊢
    exact hx1.symm.trans hx2
  · -- The space is indiscrete, so the only neighbourhood of a point is the whole space,
    -- and that meets every one of the infinitely many singletons.
    intro h
    obtain ⟨U, hU, hfin⟩ := h (ULift.up 0)
    have hUu : U = univ := by
      rcases (TopologicalSpace.isOpen_top_iff U).1 hU.1 with h0 | h0
      · exact absurd (h0 ▸ hU.2 : ULift.up 0 ∈ (∅ : Set (ULift.{u} ℕ))) (Set.notMem_empty _)
      · exact h0
    have hall : {s : ULift.{u} ℕ | (U ∩ {s}).Nonempty} = univ := by
      ext s
      simp [hUu]
    rw [hall] at hfin
    exact Set.infinite_univ hfin

/-- Engelking 5.2.D.star-finite-remarks. A star-finite open cover of a topological space is locally finite. -/
theorem locallyFiniteFamily_of_isStarFinite_isOpenCover_remark {X : Type u} [TopologicalSpace X] {S : Type*}
    (A : S → Set X) (hA : IsOpenCover A) (h : IsStarFinite A) :
    LocallyFiniteFamily A := by
  exact h.locallyFiniteFamily_of_isOpenCover hA

end Engelking
