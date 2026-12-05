import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_19
open Set Topology
namespace Engelking

universe u

/-- The family of singletons is a network for any space. -/
private theorem singletons_isNetwork {X : Type u} [TopologicalSpace X] :
    IsNetwork (Set.range fun x : X => ({x} : Set X)) := by
  intro x U hU
  exact ⟨{x}, ⟨x, rfl⟩, mem_singleton x, singleton_subset_iff.2 hU.2⟩

/-- Engelking 3.1.21. The weight of a compact space is at most its cardinality. -/
theorem weight_le_card_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    weight X ≤ Cardinal.mk X := by
  -- For compact spaces the weight equals the network weight (3.1.19), and singletons form a
  -- network of cardinality at most `|X|`.
  calc weight X = networkWeight X := (networkWeight_eq_weight_of_isCompactSpace hX).symm
    _ ≤ Cardinal.mk (Set.range fun x : X => ({x} : Set X)) := networkWeight_le_mk singletons_isNetwork
    _ ≤ Cardinal.mk X := Cardinal.mk_range_le

end Engelking
