import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_3

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.5. A product of subsets `A s ⊆ X s` of a family of nonempty spaces is dense in the
Tychonoff product `∏ X s` exactly when each factor `A s` is dense in `X s`. -/
theorem dense_pi_univ_iff_forall_dense {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hX : ∀ s, Nonempty (X s)) (A : ∀ s, Set (X s)) :
    Dense (Set.pi univ A) ↔ ∀ s, Dense (A s) := by
  classical
  constructor
  · intro h s
    rw [dense_iff_closure_eq]
    refine Set.eq_univ_of_forall fun y => ?_
    -- Pad `y` with arbitrary points in the other factors to get a point of `∏ X s`.
    set z : ∀ t, X t := Function.update (fun t => (hX t).some) s y with hz
    have hzmem : z ∈ closure (Set.pi univ A) := by
      rw [h.closure_eq]
      exact Set.mem_univ z
    rw [closure_pi_set] at hzmem
    have hys : z s ∈ closure (A s) := hzmem s (Set.mem_univ s)
    simpa [hz] using hys
  · intro h
    exact dense_pi univ fun s _ => h s

end Engelking
