import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.D.nw-bounds. The network weight of a topological space is at most its weight. -/
theorem networkWeight_le_weight_bound {X : Type u} [TopologicalSpace X] :
    networkWeight X ≤ weight X :=
  -- A base is a network, so the glossary bridge lemma applies directly.
  networkWeight_le_weight

/-- Engelking 3.1.D.nw-bounds. The network weight of a topological space is at most its cardinality. -/
theorem networkWeight_le_card_bound {X : Type u} [TopologicalSpace X] :
    networkWeight X ≤ Cardinal.mk X := by
  -- The singletons form a network: for `x ∈ U` open, the set `{x}` lies between `x` and `U`.
  have hnet : IsNetwork (Set.range (fun x : X => ({x} : Set X))) :=
    fun x U hU => ⟨{x}, ⟨x, rfl⟩, rfl, Set.singleton_subset_iff.2 hU.2⟩
  exact (networkWeight_le_mk hnet).trans Cardinal.mk_range_le

end Engelking
