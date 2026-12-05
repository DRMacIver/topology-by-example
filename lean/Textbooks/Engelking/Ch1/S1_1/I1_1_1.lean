import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.1. A point in the closure of a set meets every neighbourhood of the point
in that set. -/
theorem forall_isNbhd_inter_ne_empty_of_mem_closure {x : X} {A : Set X} (hx : x ∈ closure A) :
    ∀ U, IsNbhd x U → U ∩ A ≠ ∅ := by
  -- Unfold closure membership into the neighbourhood language, then take non-emptiness.
  intro U hU
  exact Set.nonempty_iff_ne_empty.1 (mem_closure_iff_forall_isNbhd.1 hx U hU)

/-- Engelking 1.1.1. If a point has the property that each of its neighbourhoods meets the set,
then some base at the point consists of sets that each meet the set. -/
theorem exists_isBaseAt_inter_ne_empty_of_forall_isNbhd {x : X} {A : Set X}
    (h : ∀ U, IsNbhd x U → U ∩ A ≠ ∅) :
    ∃ B : Set (Set X), IsBaseAt x B ∧ ∀ U ∈ B, U ∩ A ≠ ∅ :=
  -- The family of all neighbourhoods of `x` is a base at `x`, and by (h) each of them meets `A`.
  ⟨{U | IsNbhd x U}, isBaseAt_isNbhd x, fun U hU => h U hU⟩

/-- Engelking 1.1.1. If some base at a point consists of sets that each meet the set, then the
point lies in the closure of the set. -/
theorem mem_closure_of_exists_isBaseAt_inter_ne_empty {x : X} {A : Set X}
    (h : ∃ B : Set (Set X), IsBaseAt x B ∧ ∀ U ∈ B, U ∩ A ≠ ∅) :
    x ∈ closure A := by
  -- Given a neighbourhood `U` of `x`, the base element inside `U` meets `A`, so `U` meets `A`.
  obtain ⟨B, hB, hmeet⟩ := h
  refine mem_closure_iff_forall_isNbhd.2 fun U hU => ?_
  obtain ⟨V, hVB, -, hVU⟩ := hB.2 U hU
  obtain ⟨y, hy⟩ := Set.nonempty_iff_ne_empty.2 (hmeet V hVB)
  exact ⟨y, hVU hy.1, hy.2⟩

end Engelking
