import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.D.separated-sets-facts: for disjoint sets, separation is equivalent to each set
containing no accumulation point of the other. -/
theorem areSeparated_iff_inter_derived_eq_empty_of_disjoint {A B : Set X} (hAB : Disjoint A B) :
    AreSeparated A B ↔ A ∩ derived B = ∅ ∧ derived A ∩ B = ∅ := by
  -- The closure of a set is the set together with its accumulation points; the set part is
  -- disjoint from the other set, so only the accumulation points matter.
  have hdisj : A ∩ B = ∅ := Set.disjoint_iff_inter_eq_empty.mp hAB
  have h1 : A ∩ closure B = A ∩ derived B := by
    rw [closure_eq_self_union_derivedSet, derived_eq_derivedSet, Set.inter_union_distrib_left,
      hdisj, Set.empty_union]
  have h2 : closure A ∩ B = derived A ∩ B := by
    rw [closure_eq_self_union_derivedSet, derived_eq_derivedSet, Set.union_inter_distrib_right,
      hdisj, Set.empty_union]
  unfold AreSeparated
  rw [h1, h2]

/-- Engelking 2.1.D.separated-sets-facts: any two disjoint closed sets are separated. -/
theorem areSeparated_of_disjoint_of_isClosed {A B : Set X} (hAB : Disjoint A B)
    (hA : IsClosed A) (hB : IsClosed B) : AreSeparated A B := by
  unfold AreSeparated
  rw [hA.closure_eq, hB.closure_eq]
  exact ⟨Set.disjoint_iff_inter_eq_empty.mp hAB, Set.disjoint_iff_inter_eq_empty.mp hAB⟩

/-- Engelking 2.1.D.separated-sets-facts: any two disjoint open sets are separated. -/
theorem areSeparated_of_disjoint_of_isOpen {A B : Set X} (hAB : Disjoint A B)
    (hA : IsOpen A) (hB : IsOpen B) : AreSeparated A B := by
  unfold AreSeparated
  exact ⟨Set.disjoint_iff_inter_eq_empty.mp (hAB.closure_right hA),
    Set.disjoint_iff_inter_eq_empty.mp (hAB.closure_left hB)⟩

/-- Engelking 2.1.D.separated-sets-facts: subsets of separated sets are separated. -/
theorem AreSeparated.mono {A B A₁ B₁ : Set X} (h : AreSeparated A B)
    (hA₁ : A₁ ⊆ A) (hB₁ : B₁ ⊆ B) : AreSeparated A₁ B₁ := by
  unfold AreSeparated at h ⊢
  obtain ⟨h1, h2⟩ := h
  refine ⟨Set.eq_empty_of_subset_empty (fun x hx => ?_),
    Set.eq_empty_of_subset_empty (fun x hx => ?_)⟩
  · have hmem : x ∈ A ∩ closure B := ⟨hA₁ hx.1, closure_mono hB₁ hx.2⟩
    rw [h1] at hmem
    exact hmem
  · have hmem : x ∈ closure A ∩ B := ⟨closure_mono hA₁ hx.1, hB₁ hx.2⟩
    rw [h2] at hmem
    exact hmem

end Engelking
