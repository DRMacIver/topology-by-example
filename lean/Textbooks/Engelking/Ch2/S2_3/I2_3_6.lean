import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_4.I1_4_9

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.3.6. A map into a Cartesian product of spaces, with the Tychonoff topology, is
continuous exactly when its composition with each coordinate projection is continuous. The
projection onto the coordinate `s` is `y ↦ y s`. -/
theorem continuous_iff_forall_continuous_comp_proj {X : Type u} [TopologicalSpace X]
    {S : Type v} {Y : S → Type u} [∀ s, TopologicalSpace (Y s)] (f : X → ∀ s, Y s) :
    Continuous f ↔ ∀ s, Continuous ((fun y : ∀ s, Y s => y s) ∘ f) := by
  -- The Tychonoff topology on the product is the product topology, and Mathlib's
  -- `continuous_pi_iff` says exactly that continuity can be checked coordinatewise.
  exact continuous_pi_iff

end Engelking
