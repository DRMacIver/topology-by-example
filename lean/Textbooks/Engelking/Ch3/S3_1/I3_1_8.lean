import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_6

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.8. In a Hausdorff space, every compact subspace is a closed subset. -/
theorem isClosed_of_isCompact_of_t2Space {X : Type u} [TopologicalSpace X] [T2Space X]
    {A : Set X} (hA : IsCompact A) : IsClosed A := by
  -- Show the complement is open: each point outside `A` has an open neighbourhood disjoint from `A`,
  -- obtained by separating the compact set `A` from the compact singleton `{x}` (Engelking 3.1.6).
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have hAx : Disjoint A {x} := Set.disjoint_singleton_right.2 hx
  obtain ⟨U, V, hU, hV, hAU, hxV, hUV⟩ :=
    isCompact_isCompact_separated_of_t2Space hA isCompact_singleton (Set.disjoint_iff_inter_eq_empty.1 hAx)
  refine ⟨V, fun y hy hyA => ?_, hV, hxV (mem_singleton x)⟩
  exact (Set.eq_empty_iff_forall_notMem.1 hUV) y ⟨hAU hyA, hy⟩

end Engelking
