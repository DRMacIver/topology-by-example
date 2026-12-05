import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.discrete-finite-locally-finite. Every discrete indexed family of subsets of `X`
is locally finite. -/
theorem locallyFiniteFamily_of_discreteFamily {S : Type*} {A : S → Set X}
    (h : DiscreteFamily A) : LocallyFiniteFamily A := by
  -- Each point has a neighbourhood meeting at most one `A s`, so in particular it meets
  -- only finitely many.
  intro x
  obtain ⟨U, hU, hs⟩ := h x
  exact ⟨U, hU, hs.finite⟩

/-- Engelking 1.1.D.discrete-finite-locally-finite. Every indexed family of subsets of `X` indexed
by a finite type is locally finite. -/
theorem locallyFiniteFamily_of_finiteIndex {S : Type*} [Finite S] (A : S → Set X) :
    LocallyFiniteFamily A := by
  -- The whole space is a neighbourhood of every point, and only finitely many indices exist.
  intro x
  exact ⟨univ, ⟨isOpen_univ, mem_univ x⟩, Set.toFinite _⟩

end Engelking
