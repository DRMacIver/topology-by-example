import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_D_C1_C3

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.closure. The family of closed sets containing a given set `A` is non-empty,
since the whole space is closed. -/
theorem closedSupersets_nonempty (A : Set X) :
    {F : Set X | IsClosed F ∧ A ⊆ F}.Nonempty :=
  ⟨univ, closed_univ_mem, A.subset_univ⟩

/-- Engelking 1.1.D.closure. The intersection of all closed supersets of `A` is closed. -/
theorem isClosed_sInter_closedSupersets (A : Set X) :
    IsClosed (⋂₀ {F : Set X | IsClosed F ∧ A ⊆ F}) :=
  -- Each member of the family is closed, so the intersection is closed by the earlier closed-set lemma.
  closed_sInter_mem _ fun _ hF => hF.1

/-- Engelking 1.1.D.closure. The closure of `A` is the intersection of all closed sets containing `A`. -/
theorem closure_eq_sInter_closedSupersets (A : Set X) :
    closure A = ⋂₀ {F : Set X | IsClosed F ∧ A ⊆ F} := by
  apply Set.Subset.antisymm
  · -- `closure A` lies in every closed superset of `A`.
    exact subset_sInter fun F hF => closure_minimal hF.2 hF.1
  · -- `closure A` itself is a closed superset of `A`, so the intersection lies inside it.
    exact sInter_subset_of_mem ⟨isClosed_closure, subset_closure⟩

/-- Engelking 1.1.D.closure. The closure of any set is a closed set. -/
theorem isClosed_closure_of_closedSupersets (A : Set X) :
    IsClosed (closure A) := by
  rw [closure_eq_sInter_closedSupersets]
  exact isClosed_sInter_closedSupersets A

/-- Engelking 1.1.D.closure. Every set is contained in its closure. -/
theorem subset_closure_of_closedSupersets (A : Set X) :
    A ⊆ closure A := by
  rw [closure_eq_sInter_closedSupersets]
  exact subset_sInter fun _ hF => hF.2

/-- Engelking 1.1.D.closure. The closure of `A` is contained in every closed set that contains `A`,
so it is the smallest closed set containing `A`. -/
theorem closure_subset_of_isClosed {A F : Set X} (hF : IsClosed F) (hAF : A ⊆ F) :
    closure A ⊆ F := by
  rw [closure_eq_sInter_closedSupersets]
  exact sInter_subset_of_mem ⟨hF, hAF⟩

end Engelking
