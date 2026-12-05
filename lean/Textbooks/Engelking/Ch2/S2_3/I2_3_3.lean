import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_1.I1_1_1
import Engelking.Ch2.S2_3.I2_3_1

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.3. For a family of subsets `A s ⊆ X s` of a family of spaces, the closure of
the product `∏ A s` in the Tychonoff product `∏ X s` is the product of the closures `closure (A s)`. -/
theorem closure_pi_eq_pi_closure {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (A : ∀ s, Set (X s)) :
    closure (Set.pi univ A) = Set.pi univ (fun s => closure (A s)) := by
  -- A point lies in the closure of the product exactly when every coordinate lies in the closure
  -- of the corresponding factor: this is the neighbourhood argument of the book, packaged in
  -- Mathlib's `closure_pi_set`.
  exact closure_pi_set univ A

end Engelking
