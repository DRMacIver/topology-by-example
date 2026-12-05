import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_3
import Engelking.Ch6.S6_1.I6_1_10
import Engelking.Ch6.S6_1.I6_1_12
import Engelking.Ch6.S6_1.I6_1_13
open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.1.15. For a family of non-empty spaces `X s` indexed by `S`, the Cartesian product
`∀ s, X s` (with the Tychonoff topology, Mathlib's `Pi` topology) is connected if and only if every
factor `X s` is connected. -/
theorem preconnectedSpace_pi_iff_forall_preconnectedSpace {S : Type u} {X : S → Type v}
    [∀ s, TopologicalSpace (X s)] (hne : ∀ s, Nonempty (X s)) :
    PreconnectedSpace (∀ s, X s) ↔ ∀ s, PreconnectedSpace (X s) := by
  constructor
  · intro hX s
    -- Each factor is the image of the connected product under the continuous projection,
    -- and the projection is onto because all factors are non-empty.
    have := hX
    have hsurj : Function.Surjective (fun f : ∀ t, X t => f s) := by
      have : ∀ t, Nonempty (X t) := hne
      exact Function.surjective_eval s
    have h := isPreconnected_range (f := fun f : ∀ t, X t => f s) (continuous_apply s)
    rw [hsurj.range_eq] at h
    exact preconnectedSpace_iff_univ.mpr h
  · intro h
    -- Cartesian products of connected spaces are connected (Mathlib's `Pi` instance).
    have : ∀ s, PreconnectedSpace (X s) := h
    exact inferInstance

end Engelking
