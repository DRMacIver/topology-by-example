import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.closure-monotone. Taking closures preserves inclusion: if `A ⊆ B`
then the closure of `A` is contained in the closure of `B`. -/
theorem closure_monotone_of_subset {A B : Set X} (h : A ⊆ B) :
    closure A ⊆ closure B :=
  -- Closure is monotone in the Mathlib order on sets, so this is immediate.
  closure_mono h

end Engelking
