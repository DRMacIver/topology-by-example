import Engelking.Glossary.Ch1
open Set Topology

universe u

namespace Engelking

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.base-at-point-facts. The members of a base that contain a fixed point
form a base at that point. -/
theorem isBaseAt_setOf_mem_and_mem_of_isBase {B : Set (Set X)} (hB : IsBase B) (x : X) :
    IsBaseAt x {U | U ∈ B ∧ x ∈ U} := by
  -- Neighbourhoods of `x` are open and contain `x`; a member of `B` inside such a
  -- neighbourhood contains `x` automatically, so it is in the family.
  rw [isBase_iff_forall_isNbhd] at hB
  refine ⟨fun U hU => ⟨hB.1 U hU.1, hU.2⟩, fun V hV => ?_⟩
  obtain ⟨U, hU, hxU, hUV⟩ := hB.2 x V hV
  exact ⟨U, ⟨hU, hxU⟩, hxU, hUV⟩

/-- Engelking 1.1.D.base-at-point-facts. If a base at each point is chosen, the union of
all the chosen families is a base for the space. -/
theorem isBase_iUnion_of_forall_isBaseAt {B : X → Set (Set X)} (h : ∀ x, IsBaseAt x (B x)) :
    IsBase (⋃ x, B x) := by
  -- Check the neighbourhood characterisation of a base: every member is open (it lies in
  -- some `B y`, a neighbourhood of `y`), and every neighbourhood of `x` contains a member
  -- of the chosen base at `x`, which is in the union.
  rw [isBase_iff_forall_isNbhd]
  refine ⟨fun U hU => ?_, fun x V hV => ?_⟩
  · obtain ⟨y, hy⟩ := mem_iUnion.1 hU
    exact ((h y).1 U hy).1
  · obtain ⟨U, hU, hxU, hUV⟩ := (h x).2 V hV
    exact ⟨U, mem_iUnion.2 ⟨x, hU⟩, hxU, hUV⟩

end Engelking
