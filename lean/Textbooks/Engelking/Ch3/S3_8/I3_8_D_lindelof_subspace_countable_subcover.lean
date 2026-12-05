import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.D.lindelof-subspace-countable-subcover. If a subspace `A` of `X` has the Lindelöf
property, then every family of open subsets of `X` whose union contains `A` has a countable
subfamily whose union still contains `A`. -/
theorem exists_countable_of_isLindelofSpace_subset_iUnion {X : Type u} [TopologicalSpace X]
    (A : Set X) (hA : IsLindelofSpace ↥A) {S : Type*} (U : S → Set X) (hU : ∀ s, IsOpen (U s))
    (hcov : A ⊆ ⋃ s, U s) :
    ∃ T : Set S, T.Countable ∧ A ⊆ ⋃ s ∈ T, U s := by
  -- Lindelöf as a subspace gives Lindelöf as a set in `X`, and then the
  -- covering property of `A` by the open sets `U s` yields a countable subcover.
  have hA' : IsLindelof A := isLindelof_iff_lindelofSpace.mpr (isLindelofSpace_iff_mathlib.mp hA).2
  exact hA'.elim_countable_subcover U hU hcov

end Engelking
