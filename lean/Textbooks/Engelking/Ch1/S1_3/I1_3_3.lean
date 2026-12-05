import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_1
open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.3.3. A point lies in the derived set of `A` exactly when each of its
neighbourhoods contains a point of `A` other than the point itself. -/
theorem mem_derived_iff_forall_isNbhd_exists_ne {x : X} {A : Set X} :
    x ∈ derived A ↔ ∀ U : Set X, IsNbhd x U → ∃ y ∈ U, y ∈ A ∧ y ≠ x := by
  -- Reshuffle the bridge `mem_derived_iff_forall_isNbhd` (which groups `y ∈ U ∩ A`).
  rw [mem_derived_iff_forall_isNbhd]
  constructor
  · intro h U hU
    obtain ⟨y, ⟨hy1, hy2⟩, hy3⟩ := h U hU
    exact ⟨y, hy1, hy2, hy3⟩
  · intro h U hU
    obtain ⟨y, hy1, hy2, hy3⟩ := h U hU
    exact ⟨y, ⟨hy1, hy2⟩, hy3⟩

/-- Engelking 1.3.3. The same criterion may be checked on any base at the point: a point lies in
the derived set of `A` exactly when every member of a base at it contains a point of `A` other
than the point itself. -/
theorem mem_derived_iff_forall_isBaseAt_exists_ne {x : X} {A : Set X} {B : Set (Set X)}
    (hB : IsBaseAt x B) :
    x ∈ derived A ↔ ∀ U ∈ B, ∃ y ∈ U, y ∈ A ∧ y ≠ x := by
  constructor
  · -- Members of a base are neighbourhoods, so the neighbourhood criterion applies to them.
    intro h U hU
    exact mem_derived_iff_forall_isNbhd_exists_ne.1 h U (hB.1 U hU)
  · -- Any neighbourhood contains a base member `U ∋ x`, which contains the witness.
    intro h
    refine mem_derived_iff_forall_isNbhd_exists_ne.2 fun V hV => ?_
    obtain ⟨U, hUB, -, hUV⟩ := hB.2 V hV
    obtain ⟨y, hyU, hyA, hyx⟩ := h U hUB
    exact ⟨y, hUV hyU, hyA, hyx⟩

end Engelking
