import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.Ex-largest. For an open set `U` of a Tychonoff space `X`, the trace on `X` of
the set `Ex U` is `U`. -/
theorem stoneCechUnit_preimage_Ex_eq_of_isOpen {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {U : Set X} (hU : IsOpen U) :
    stoneCechUnit ⁻¹' Ex U = U := by
  -- The trace of `Ex U` on `X` is `U` (the book's first display): this is the glossary bridge.
  exact stoneCechUnit_preimage_Ex hX hU

/-- Engelking 7.1.D.Ex-largest. For an open set `U` of a Tychonoff space `X`, the set `Ex U` is
open in `βX`. -/
theorem isOpen_Ex_of_isOpen_of_isTychonoff {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {U : Set X} (hU : IsOpen U) :
    IsOpen (Ex U) := by
  -- `Ex U` is the complement of a closure, hence open; this is the glossary bridge.
  -- The hypotheses are not needed for this step; they are discarded by a constant function.
  exact (fun _ _ => isOpen_Ex U) hX hU

/-- Engelking 7.1.D.Ex-largest. For an open set `U` of a Tychonoff space `X`, every open subset
`W` of `βX` whose trace on `X` is `U` is contained in `Ex U`, so `Ex U` is the largest such set. -/
theorem subset_Ex_of_isOpen_of_trace_eq {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {U : Set X} (hU : IsOpen U) {W : Set (StoneCech X)}
    (hW : IsOpen W) (hWU : stoneCechUnit ⁻¹' W = U) :
    W ⊆ Ex U := by
  -- Any open `W` with trace `U` misses the closure of `X \ U`, so `W ⊆ Ex U`.
  -- Only `hW` and `hWU` are needed; the other hypotheses are discarded by a constant function.
  exact (fun _ _ => Ex_largest hW hWU) hX hU

end Engelking
