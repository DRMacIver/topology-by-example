import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_5

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.3.6. For every locally compact space `X`, the weight of `X` is at most the
cardinality of `X`. -/
theorem weight_le_card_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) : weight X ≤ Cardinal.mk X := by
  -- The singletons form a network, so `nw(X) ≤ |X|`; by 3.3.5 `w(X) = nw(X)`.
  have hnet : IsNetwork (range fun x : X => ({x} : Set X)) := by
    intro x U hU
    exact ⟨{x}, ⟨x, rfl⟩, mem_singleton x, singleton_subset_iff.2 hU.2⟩
  rw [← networkWeight_eq_weight_of_isLocallyCompactSpace hX]
  exact (networkWeight_le_mk hnet).trans Cardinal.mk_range_le

end Engelking
