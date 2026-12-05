import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.4.3. For two topologies `O₁` and `O₂` on the same set `X`, the identity map
from `(X, O₁)` to `(X, O₂)` is continuous exactly when `O₁` is finer than `O₂`. -/
theorem continuous_id_iff_finer (O₁ O₂ : TopologicalSpace X) :
    @Continuous X X O₁ O₂ id ↔ Finer O₁ O₂ := by
  -- Preimages under the identity are the sets themselves, so both directions
  -- reduce to the definition of `Finer`.
  refine ⟨fun h U hU => ?_, fun h => ?_⟩
  · simpa using @Continuous.isOpen_preimage X X O₁ O₂ id h U hU
  · exact @Continuous.mk X X O₁ O₂ id fun U hU => h U hU

end Engelking
