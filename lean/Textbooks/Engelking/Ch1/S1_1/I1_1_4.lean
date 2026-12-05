import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.4. A point lies in the interior of a set exactly when some neighbourhood
of that point is contained in the set. -/
theorem mem_interior_iff_exists_isNbhd_subset (x : X) (A : Set X) :
    x ∈ interior A ↔ ∃ U : Set X, IsNbhd x U ∧ U ⊆ A := by
  -- The interior is the union of the open subsets of `A`, so `x` lies in it exactly when
  -- some open set containing `x` is contained in `A`; that open set is the neighbourhood.
  rw [mem_interior]
  constructor
  · rintro ⟨t, hts, ht, hxt⟩
    exact ⟨t, ⟨ht, hxt⟩, hts⟩
  · rintro ⟨U, ⟨hU, hxU⟩, hUA⟩
    exact ⟨U, hUA, hU, hxU⟩

end Engelking
