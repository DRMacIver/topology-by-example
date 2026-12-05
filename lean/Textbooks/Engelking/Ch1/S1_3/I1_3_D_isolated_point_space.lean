import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.isolated-point-space. Intermediate step: a one-point set is open exactly when
it equals the complement of the closure of the complement of that point. -/
theorem isOpen_singleton_iff_eq_compl_closure_compl {X : Type u} [TopologicalSpace X] (x : X) :
    IsOpen ({x} : Set X) ↔ ({x} : Set X) = univ \ closure (univ \ {x}) := by
  -- Complements turn `univ \ closure (univ \ {x})` into `(closure {x}ᶜ)ᶜ`, which is the interior
  -- of `{x}`; a set equals its interior exactly when it is open.
  have h : univ \ closure (univ \ {x}) = interior ({x} : Set X) := by
    simp only [← compl_eq_univ_sdiff, closure_compl, compl_compl]
  rw [h]
  exact (eq_comm.trans interior_eq_iff_isOpen).symm

/-- Engelking 1.3.D.isolated-point-space. A point of a space is an isolated point of that space
if and only if the one-point set containing it is open. -/
theorem isolatedPoint_space_iff_isOpen_singleton {X : Type u} [TopologicalSpace X] (x : X) :
    IsIsolatedPoint x ↔ IsOpen ({x} : Set X) := by
  -- Glossary bridge: `x` is isolated in the space iff `x ∉ closure (X \ {x})`, which is exactly
  -- the condition `{x} = X \ closure (X \ {x})` of the previous result.
  exact isIsolatedPoint_iff_isOpen_singleton

end Engelking
