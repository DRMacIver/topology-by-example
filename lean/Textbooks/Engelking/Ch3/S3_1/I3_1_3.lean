import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

/-- Engelking 3.1.3. If a subset `A` of a space `X` is compact, then from any indexed family of open
sets whose union contains `A` one can pick finitely many members whose union still contains `A`. -/
theorem isCompact_exists_finite_subcover {X : Type*} [TopologicalSpace X] {S : Type*}
    {A : Set X} (hA : IsCompact A) (U : S → Set X) (hU : ∀ s, IsOpen (U s))
    (hcov : A ⊆ ⋃ s, U s) :
    ∃ T : Set S, T.Finite ∧ A ⊆ ⋃ s ∈ T, U s := by
  -- Compactness gives a finite subfamily covering `A`; a finset is in particular a finite set.
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover U hU hcov
  exact ⟨(t : Set S), t.finite_toSet, ht⟩

end Engelking
