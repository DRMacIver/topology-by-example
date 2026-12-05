import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_6.I1_6_6

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.3.34. A net in a Cartesian product converges to a point of the product if and
only if each coordinate net (the image of the net under the projection to that factor)
converges to the corresponding coordinate of the point. -/
theorem isLimit_pi_iff_forall_isLimit_eval {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (T : Net.{u, v} (∀ s, X s)) (x : ∀ s, X s) :
    T.IsLimit x ↔ ∀ s, (Net.map (fun y : (∀ s, X s) => y s) T).IsLimit (x s) := by
  -- Convergence of nets is convergence along `atTop`; in a product this is coordinatewise
  -- convergence, which is Mathlib's `tendsto_pi_nhds`.
  rw [Net.isLimit_iff_tendsto, tendsto_pi_nhds]
  refine forall_congr' fun s => ?_
  rw [Net.isLimit_iff_tendsto]
  rfl

end Engelking
