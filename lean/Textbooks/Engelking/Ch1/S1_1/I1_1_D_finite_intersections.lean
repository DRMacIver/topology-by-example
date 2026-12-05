import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.1.D.finite-intersections. An intersection of finitely many open sets, indexed by a
finite type, is open. -/
theorem isOpen_iInter_of_finite_family {X : Type u} [TopologicalSpace X] {ι : Type*} [Finite ι]
    {U : ι → Set X} (hU : ∀ i, IsOpen (U i)) : IsOpen (⋂ i, U i) := by
  -- Axiom (O2) gives closure under binary intersections; induction on the finite index set
  -- is packaged in Mathlib.
  exact isOpen_iInter_of_finite hU

/-- Engelking 1.1.D.finite-intersections. An intersection of a finite, unindexed family of open
sets is open. -/
theorem isOpen_sInter_of_finite_family {X : Type u} [TopologicalSpace X] {𝓕 : Set (Set X)}
    (h𝓕 : 𝓕.Finite) (hopen : ∀ A ∈ 𝓕, IsOpen A) : IsOpen (⋂₀ 𝓕) :=
  h𝓕.isOpen_sInter hopen

end Engelking
