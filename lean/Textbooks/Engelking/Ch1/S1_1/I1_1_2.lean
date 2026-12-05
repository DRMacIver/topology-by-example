import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_1

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.2. An open set disjoint from `A` is also disjoint from the closure of `A`. -/
theorem IsOpen.inter_closure_eq_empty_of_inter_eq_empty {U A : Set X} (hU : IsOpen U)
    (hUA : U ∩ A = ∅) :
    U ∩ closure A = ∅ := by
  -- If a point of `U` lay in the closure of `A`, then by 1.1.1 the open neighbourhood `U`
  -- would meet `A`, contradicting `U ∩ A = ∅`.
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨hxU, hxcl⟩
  have hmeet := forall_isNbhd_inter_ne_empty_of_mem_closure hxcl U ⟨hU, hxU⟩
  exact hmeet hUA

/-- Engelking 1.1.2. If `U` and `V` are disjoint open sets, then `U` does not meet the closure of `V`. -/
theorem IsOpen.inter_closure_eq_empty_of_disjoint_open {U V : Set X} (hU : IsOpen U)
    (_hV : IsOpen V) (hUV : U ∩ V = ∅) :
    U ∩ closure V = ∅ :=
  -- Apply the previous statement with `A := V`, using `U ∩ V = ∅`.
  IsOpen.inter_closure_eq_empty_of_inter_eq_empty hU hUV

/-- Engelking 1.1.2. If `U` and `V` are disjoint open sets, then the closure of `U` does not meet `V`. -/
theorem IsOpen.closure_inter_eq_empty_of_disjoint_open {U V : Set X} (hU : IsOpen U)
    (hV : IsOpen V) (hUV : U ∩ V = ∅) :
    closure U ∩ V = ∅ := by
  -- Symmetric to the previous statement: swap the roles of `U` and `V`.
  rw [Set.inter_comm]
  exact IsOpen.inter_closure_eq_empty_of_disjoint_open hV hU (by rw [Set.inter_comm]; exact hUV)

end Engelking
