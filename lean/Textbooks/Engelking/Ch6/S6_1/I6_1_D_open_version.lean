import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.D.open-version. A space is connected if and only if it is not the union of two
non-empty disjoint open subsets. This is the open analogue of the closed-set characterisation in
Corollary 6.1.2. The connected notion is Mathlib's `PreconnectedSpace`, which admits the empty space. -/
theorem preconnectedSpace_iff_not_exists_open_union {X : Type u} [TopologicalSpace X] :
    PreconnectedSpace X ↔
      ¬ ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ V.Nonempty ∧ Disjoint U V ∧ U ∪ V = univ := by
  -- Pass to the cover formulation of connectedness for the whole space, with open covers.
  rw [preconnectedSpace_iff_univ, isPreconnected_iff_subset_of_disjoint]
  constructor
  · -- A separation by open sets forces one of the two pieces to be the whole space.
    intro h ⟨U, V, hUo, hVo, ⟨x, hx⟩, ⟨y, hy⟩, hdisj, hcov⟩
    have hsub : univ ⊆ U ∪ V := by rw [hcov]
    have hinter : univ ∩ (U ∩ V) = ∅ := by
      rw [univ_inter]
      exact Set.disjoint_iff_inter_eq_empty.mp hdisj
    rcases h U V hUo hVo hsub hinter with h1 | h2
    · exact Set.disjoint_left.mp hdisj (h1 (mem_univ y)) hy
    · exact Set.disjoint_left.mp hdisj hx (h2 (mem_univ x))
  · -- If the space is covered by two open sets that are disjoint on the space, one of them is all
    -- of it; otherwise the two proper pieces give a separation.
    intro hnot u v hu hv hcov hinter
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
    exact hnot ⟨u, v, hu, hv, ⟨y, hyu⟩, ⟨x, hxv⟩, hdisj, Set.univ_subset_iff.mp hcov⟩

end Engelking
