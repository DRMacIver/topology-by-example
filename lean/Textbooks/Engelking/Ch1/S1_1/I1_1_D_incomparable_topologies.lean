import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_8

open Set Topology

namespace Engelking

variable {X : Type*}

/-- Engelking 1.1.D.incomparable-topologies. For an infinite set `X` and two distinct points
`x₀`, `x₀'`, the cofinite-at-a-point topologies determined by `x₀` and by `x₀'` are incomparable:
neither is finer than the other. -/
theorem incomparable_cofiniteAtPoint [Infinite X] {x₀ x₀' : X} (h : x₀ ≠ x₀') :
    Incomparable (cofiniteAtPoint x₀) (cofiniteAtPoint x₀') := by
  -- The one-point set `{x₀}` is open for the topology at `x₀'` (it avoids `x₀'`) but not
  -- for the topology at `x₀`, since its complement is infinite. Symmetrically for `{x₀'}`.
  rw [incomparable_iff, ← finer_iff_le, ← finer_iff_le]
  refine ⟨fun hF => ?_, fun hF => ?_⟩
  · have hO' : IsOpen[cofiniteAtPoint x₀'] {x₀} :=
      (isOpen_cofiniteAtPoint_iff x₀' _).2 (Or.inl (by simpa using h.symm))
    rcases (isOpen_cofiniteAtPoint_iff x₀ _).1 (hF {x₀} hO') with h1 | h2
    · exact h1 (Set.mem_singleton x₀)
    · exact Set.infinite_univ (by simpa using h2.union (Set.finite_singleton x₀))
  · have hO : IsOpen[cofiniteAtPoint x₀] {x₀'} :=
      (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl (by simpa using h))
    rcases (isOpen_cofiniteAtPoint_iff x₀' _).1 (hF {x₀'} hO) with h1 | h2
    · exact h1 (Set.mem_singleton x₀')
    · exact Set.infinite_univ (by simpa using h2.union (Set.finite_singleton x₀'))

end Engelking
