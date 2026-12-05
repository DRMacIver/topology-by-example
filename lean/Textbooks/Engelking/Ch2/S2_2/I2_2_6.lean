import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_1.I2_1_11

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.2.6. A map out of a sum of spaces is continuous exactly when its restriction to
each summand, precomposed with the canonical embedding of that summand, is continuous. -/
theorem continuous_iff_forall_continuous_comp_sigmaMk {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {Y : Type v} [TopologicalSpace Y] (f : (Σ s, X s) → Y) :
    Continuous f ↔ ∀ s, Continuous (f ∘ (Sigma.mk s : X s → Σ s, X s)) := by
  -- Both directions are the sum topology's universal property: a map out of the sum is continuous
  -- exactly when each summand map is. Mathlib has this as `continuous_sigma_iff`. (Book 2.1.11 gives
  -- the same gluing step, but it needs both spaces in one universe, which is not the case here.)
  exact continuous_sigma_iff

end Engelking
