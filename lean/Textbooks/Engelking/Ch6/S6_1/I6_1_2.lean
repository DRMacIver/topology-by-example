import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.2. A space is connected if and only if it is not the union of two non-empty disjoint
closed subsets. Connected is `PreconnectedSpace` (the empty space counts as connected, as in 6.1.5). -/
theorem preconnectedSpace_iff_not_exists_disjoint_closed_cover {X : Type u} [TopologicalSpace X] :
    PreconnectedSpace X ↔
      ¬ ∃ X₁ X₂ : Set X, X₁.Nonempty ∧ X₂.Nonempty ∧ Disjoint X₁ X₂ ∧
        IsClosed X₁ ∧ IsClosed X₂ ∧ X₁ ∪ X₂ = univ := by
  rw [preconnectedSpace_iff_univ, isPreconnected_iff_subset_of_disjoint_closed]
  constructor
  · intro h ⟨X₁, X₂, ⟨x, hx⟩, ⟨y, hy⟩, hdisj, hc₁, hc₂, hcov⟩
    have hsub : univ ⊆ X₁ ∪ X₂ := by rw [hcov]
    have hinter : univ ∩ (X₁ ∩ X₂) = ∅ := by
      rw [univ_inter]
      exact Set.disjoint_iff_inter_eq_empty.mp hdisj
    rcases h X₁ X₂ hc₁ hc₂ hsub hinter with h1 | h2
    · exact Set.disjoint_left.mp hdisj (h1 (mem_univ y)) hy
    · exact Set.disjoint_left.mp hdisj hx (h2 (mem_univ x))
  · intro hnot u v hu hv hcov hinter
    by_cases hu' : univ ⊆ u
    · exact Or.inl hu'
    by_cases hv' : univ ⊆ v
    · exact Or.inr hv'
    exfalso
    obtain ⟨x, -, hxu⟩ := Set.not_subset.mp hu'
    obtain ⟨y, -, hyv⟩ := Set.not_subset.mp hv'
    have hxv : x ∈ v := (hcov (mem_univ x)).resolve_left hxu
    have hyu : y ∈ u := (hcov (mem_univ y)).resolve_right hyv
    have hdisj : Disjoint u v := by
      rw [Set.disjoint_iff_inter_eq_empty]
      simpa using hinter
    exact hnot ⟨u, v, ⟨y, hyu⟩, ⟨x, hxv⟩, hdisj, hu, hv, Set.univ_subset_iff.mp hcov⟩

end Engelking
