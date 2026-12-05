import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.5. The interior of a set is the complement of the closure of the complement. -/
theorem interior_eq_compl_closure_compl (A : Set X) :
    interior A = univ \ closure (univ \ A) := by
  -- Read `univ \ s` as the complement `-s`, then apply Mathlib's `interior_compl` to `-A`.
  simp only [← compl_eq_univ_sdiff]
  have h : interior (Aᶜᶜ) = (closure Aᶜ)ᶜ := interior_compl
  rwa [compl_compl] at h

end Engelking
